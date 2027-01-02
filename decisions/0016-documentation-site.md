---
title: "0016. A documentation site built from the docs, on GitHub Pages"
nav_order: 16
parent: Decisions
---

{% raw %}
# 0016. A documentation site built from the docs, on GitHub Pages

- **Status:** Accepted
- **Date:** 2026-12-30

## Context

Rath needs a website: what it is, how to start, the guide, every package's API, the examples, use cases, and which version is current. All of that is already written, in `docs/`, the package READMEs, the example READMEs and `CHANGELOG.md`. Writing it again for a site would put the same text in two places.

## Decision

The site is **built from the files that exist**, by `scripts/build-site.sh` (and its `.ps1` twin):

- Only what a site needs and the repository doesn't have lives in `docs/site/`: the home page, the use-cases page and the site's settings.
- The script copies the guide, the design, the decisions, every package README (as the API pages), every example README, the roadmap, `SECURITY.md` and `CHANGELOG.md` into `.kavach/site/` (build output, never committed). It gives each page its place in the menu and turns links between them into site links. A link to code becomes a link to the file on GitHub.
- GitHub Pages serves the `gh-pages` branch, which holds only the built site. GitHub turns it into HTML with Jekyll and the [Just the Docs](https://just-the-docs.com) theme, pinned to one version, with search.
- `sh scripts/build-site.sh --publish` builds the site and pushes it to `gh-pages`, after a change to the docs lands on `main`.

```
sh scripts/build-site.sh             # build into .kavach/site/, to look at
sh scripts/build-site.sh --publish   # build and push to gh-pages
```

## Rejected

- **A `website/` folder with its own copy of the pages:** the same text in two places, and a new top-level folder.
- **A GitHub Actions workflow:** another thing to keep working; the branch is enough.
- **Serving `docs/` as it is:** its links into `packages/` and `examples/` would break, and the API and examples wouldn't be on the site.

{% endraw %}
