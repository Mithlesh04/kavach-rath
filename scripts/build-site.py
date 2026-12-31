# Builds the documentation site from the docs, the package READMEs and the
# examples into .kavach/site/, and with --publish pushes it to the gh-pages
# branch (decision 0016). Run through build-site.sh or build-site.ps1.
import json, os, re, shutil, subprocess, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, ".kavach", "site")
REPO = "https://github.com/Mithlesh04/kavach-rath"


def read(path):
    with open(os.path.join(ROOT, path), encoding="utf-8") as f:
        return f.read()


def pages():
    """(repo path, site path, title, parent, order, has children) of every page."""
    out = [("docs/site/use-cases.md", "use-cases.md", None, None, 2, False)]
    out.append(("docs/guide/README.md", "guide/index.md", "Guide", None, 3, True))
    for n in sorted(os.listdir(os.path.join(ROOT, "docs/guide"))):
        if n != "README.md":
            out.append((f"docs/guide/{n}", f"guide/{n}", None, "Guide", int(n[:2]), False))
    out.append(("packages/README.md", "api/index.md", "API", None, 4, True))
    for i, n in enumerate(sorted(os.listdir(os.path.join(ROOT, "packages")))):
        if os.path.isfile(os.path.join(ROOT, "packages", n, "README.md")):
            out.append((f"packages/{n}/README.md", f"api/{n}.md", n, "API", 0 if n == "rath" else i + 1, False))
    out.append(("examples/README.md", "examples/index.md", "Examples", None, 5, True))
    for n in sorted(os.listdir(os.path.join(ROOT, "examples"))):
        if os.path.isfile(os.path.join(ROOT, "examples", n, "README.md")):
            out.append((f"examples/{n}/README.md", f"examples/{n}.md", n, "Examples", int(n[:2]), False))
    out.append(("docs/design/README.md", "design/index.md", "Design", None, 6, True))
    for i, n in enumerate(sorted(os.listdir(os.path.join(ROOT, "docs/design")))):
        if n != "README.md":
            out.append((f"docs/design/{n}", f"design/{n}", None, "Design", i + 1, False))
    out.append(("docs/decisions/README.md", "decisions/index.md", "Decisions", None, 7, True))
    for n in sorted(os.listdir(os.path.join(ROOT, "docs/decisions"))):
        if n != "README.md":
            out.append((f"docs/decisions/{n}", f"decisions/{n}", None, "Decisions", int(n[:4]), False))
    out += [
        ("CHANGELOG.md", "changelog.md", "Versions", None, 8, False),
        ("SECURITY.md", "security.md", "Security", None, 9, False),
        ("docs/roadmap.md", "roadmap.md", "Roadmap", None, 10, False),
        ("docs/vision.md", "vision.md", "Vision", None, 11, False),
    ]
    return out


def title_of(text):
    m = re.search(r"^# (.+)$", text, re.M)
    return m.group(1).strip() if m else "Rath"


def rewrite(text, source, dest_page, site_of):
    """Links to other pages become relative site links; links to anything
    else go to the file on GitHub."""
    here = os.path.dirname(source)
    at = os.path.dirname(dest_page)

    def link(m):
        label, target = m.group(1), m.group(2)
        if re.match(r"^[a-z]+:|^#|^/", target):
            return m.group(0)
        path, _, anchor = target.partition("#")
        full = os.path.normpath(os.path.join(here, path)).replace("\\", "/")
        if full.endswith("/") or os.path.isdir(os.path.join(ROOT, full)):
            readme = full.rstrip("/") + "/README.md"
            if readme in site_of:
                full = readme
        if full in site_of:
            dest = site_of[full][:-3] + ".html"
            rel = os.path.relpath(dest, at or ".").replace("\\", "/")
            if rel.endswith("index.html"):
                rel = rel[: -len("index.html")] or "./"
            return f"[{label}]({rel}{'#' + anchor if anchor else ''})"
        kind = "tree" if os.path.isdir(os.path.join(ROOT, full)) else "blob"
        return f"[{label}]({REPO}/{kind}/main/{full}{'#' + anchor if anchor else ''})"

    return re.sub(r"\[([^\]]*)\]\(([^)\s]+)\)", link, text)


def raw(text):
    """The page kept from Liquid: Kavach code is full of braces."""
    return "{% raw %}\n" + text.replace("{% endraw %}", "") + "\n{% endraw %}\n"


def front(title, parent, order, children):
    lines = ["---", "title: " + json.dumps(title, ensure_ascii=False), f"nav_order: {order}"]
    if parent:
        lines.append(f"parent: {parent}")
    if children:
        lines.append("has_children: true")
    return "\n".join(lines + ["---", "", ""])


def build():
    # The last publish left a git folder, whose files Windows keeps read-only.
    if os.path.exists(OUT):
        for top, dirs, files in os.walk(OUT):
            for name in dirs + files:
                os.chmod(os.path.join(top, name), 0o700)
        shutil.rmtree(OUT)
    os.makedirs(OUT)
    shutil.copy(os.path.join(ROOT, "docs/site/_config.yml"), OUT)
    listed = pages()
    site_of = {p[0]: p[1] for p in listed}
    site_of["README.md"] = "index.md"
    intro = rewrite(read("docs/site/home.md"), "docs/site/home.md", "index.md", site_of)
    home = intro + rewrite(read("README.md").split("\n", 1)[1], "README.md", "index.md", site_of)
    with open(os.path.join(OUT, "index.md"), "w", encoding="utf-8", newline="\n") as f:
        f.write(front("Home", None, 1, False) + raw("# Rath\n" + home))
    for source, dest, title, parent, order, children in listed:
        text = read(source)
        path = os.path.join(OUT, dest)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w", encoding="utf-8", newline="\n") as f:
            f.write(front(title or title_of(text), parent, order, children) + raw(rewrite(text, source, dest, site_of)))
    print(f"build-site: {len(listed) + 1} pages in {OUT}")


def publish():
    def of_root(*args):
        return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True, check=True).stdout.strip()

    def git(*args):
        subprocess.run(["git", *args], cwd=OUT, check=True)
    commit = of_root("rev-parse", "--short", "HEAD")
    git("init", "-q", "-b", "gh-pages")
    git("config", "user.name", of_root("config", "user.name"))
    git("config", "user.email", of_root("config", "user.email"))
    git("add", "-A")
    git("commit", "-q", "-m", f"Build the site from {commit}")
    git("push", "-f", f"{REPO}.git", "gh-pages")
    print("build-site: pushed to gh-pages")


if __name__ == "__main__":
    build()
    if "--publish" in sys.argv[1:]:
        publish()
