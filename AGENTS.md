# Rules for Working on Rath

These rules apply to everyone who changes this repository: people, AI assistants and AI agents. `CLAUDE.md` imports this file, so Claude Code sessions load it automatically.

If a rule here conflicts with a request, follow the request and say which rule it breaks.

## 1. Where things stand

- Rath is a web framework written in [Kavach](https://github.com/mithlesh04/kavach). It is early: see the [roadmap](docs/roadmap.md) and the [to-do list](docs/todo.md).
- Test everything: `kavach test` at the root (a Kavach workspace runs every package and example).
- Check the repository: `sh scripts/check-repo.sh` (Windows: `powershell -File scripts/check-repo.ps1`).
- The Kavach language spec is the source of truth for the language. Rath's own source of truth is its [design](docs/design/README.md) and [decision records](docs/decisions/README.md).

## 2. Where things go

| I am adding… | Put it in |
|---|---|
| A framework feature (routing, handlers, app life cycle) | `packages/rath/src/` |
| Something other frameworks could use too | A foundation package: `packages/<name>/` |
| A big or hard-to-undo choice | `docs/decisions/NNNN-short-title.md` + a row in its README |
| How Rath is built, and why | `docs/design/` |
| How to use Rath | `docs/guide/NN-topic.md` |
| Plans and order of work | `docs/roadmap.md`, `docs/todo.md` |
| Something Rath needs from Kavach | `docs/kavach-needs.md`, then tell the Kavach maintainers (section 7) |
| A teaching example | `examples/NN-topic/` |
| A usage test: one way to use one item | `tests/usage/<package>/<item>/<category>-<variant>.kav`, or a table or matrix ([format](tests/usage/format.md)) |
| A starting point for new projects | `templates/<kind>/`, a workspace member ([decision 0010](docs/decisions/0010-a-starter-template.md)) |
| A benchmark server or load script | `benchmarks/` ([decision 0008](docs/decisions/0008-benchmarks-open-model.md)) |
| A repository script | `scripts/<verb>-<thing>.sh` **and** `.ps1` |

If nothing fits, stop and ask. Don't create a new top-level folder without a decision record.

**Search first.** If a file covers the topic, edit it. Never write the same thing in two places: write it once and link to it.

**Names:** lowercase `kebab-case` for files and folders; Kavach package names are lowercase with `_`. Numbers only where order matters (decisions, guide chapters, examples).

**Connect it.** A new folder gets a `README.md` with a table of its contents, and a row in its parent's README. A new package gets a row in [packages/README.md](packages/README.md) and in the workspace `kavach.toml`.

## 3. The two layers

- **Foundation packages** (`url`, `router`, `problem`, `cors`, …) never use the `rath` package. Any library or framework may use them.
- **The framework** (`packages/rath`) puts them together. Code that only Rath needs lives there.
- A foundation package is **pure** unless it truly needs a capability. If it needs one, its README says which, and why.
- A package marks the names other packages use `pub(out)`, and only those; `pub` is for its own modules (Kavach spec 10.1).
- Every `pub(out)` function declares the capabilities it uses (`uses Net`): the users of a package grant them by name in `kavach.toml` (`can = ["Net"]`).

## 4. Security rules

Rath's promise is "secure by default". Keep it.

- **Never weaken a default** (sign-in required, strict CORS, unknown fields refused, limits, security headers, no internals in errors) without a decision record.
- **Never hand-write cryptography.** Use `std.crypto`.
- **Never log or return secrets,** tokens or passwords, even in errors. A 5xx answer carries a code and a request id, nothing else.
- **Refuse, don't repair.** Input that is ambiguous (`..`, `%2F`, a body field the path also gives) is refused, not cleaned up.
- **Every security rule has a test** that shows the attack being refused.
- Suspected vulnerabilities: follow [SECURITY.md](SECURITY.md), not a public issue.

## 5. File length: 500 lines maximum

No file we write may be longer than 500 lines. Near 400, split it by responsibility. The check script enforces it.

## 6. Testing

- Prefer `example` clauses, `require`/`ensure` and `invariant` over `test` blocks: `kavach test` generates tests from them.
- Write a `test` block for a story across several calls: a request through the app, a handler with state.
- Every bug fix comes with a test that fails before the fix.
- Never call work done with failing tests. If you could not run something, say so.

## 7. Working with Kavach

Rath is Kavach's first large user. When Rath needs something the language or standard library should give:

1. Check that it doesn't exist already: the Kavach spec, and `kavach query find`.
2. Add a row to [docs/kavach-needs.md](docs/kavach-needs.md): what, why, a minimal repro for bugs.
3. Tell the Kavach maintainers. Until it lands, use a workaround, and mark it in the code and in the to-do.
4. Never copy Kavach's own code into Rath, and never build or edit inside a Kavach checkout another session works in.

## 8. Writing style

Plain, simple English with short sentences: many readers are not native speakers. Every rule gets a short code example. Say what is not decided yet.

## 9. Before you finish

1. `kavach test` at the root: everything passes.
2. `kavach fmt --check` on what you changed.
3. `sh scripts/check-repo.sh`: no long files, no broken links.
4. Indexes and READMEs list exactly what exists.
5. Report what you changed, what you checked, and what you could not check.

## 10. Commits

- Only when asked. Subject: at most 60 characters, imperative ("Add", "Fix"), no period. Optional body: why, at most 8 lines of 72 characters.
- **AI tools are never co-authors.** No `Co-authored-by:` lines or "Generated with" notes for any AI tool. Human co-authors are welcome.
- One logical change per commit. Never commit secrets, `.env` files, `kavach_modules/` or `.kavach/`.
- `scripts/hooks/commit-msg` checks these rules. Install it once per clone: `sh scripts/install-hooks.sh` (Windows: `powershell -File scripts/install-hooks.ps1`). Never bypass it with `--no-verify`.
