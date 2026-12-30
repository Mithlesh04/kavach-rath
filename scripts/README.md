# Scripts

Repository helpers. Each has a `.sh` and a `.ps1` twin, kept in step, so every script works on Linux, macOS and Windows.

| Script | What it does |
|---|---|
| `check-repo.sh` / `check-repo.ps1` | Fails on any file over 500 lines and on broken relative links in Markdown |
| `check-examples.sh` / `check-examples.ps1` | Builds every example natively, runs it, and checks its real answers (HTTP, WebSocket, events); set `KAVACH` to the compiler |
| `new-service.sh` / `new-service.ps1` | Starts a new service from `templates/service` |
| `build-site.sh` / `build-site.ps1` | Builds the [documentation site](https://mithlesh04.github.io/kavach-rath/) from the docs, package READMEs and examples into `.kavach/site/`; `--publish` pushes it to `gh-pages` ([decision 0016](../docs/decisions/0016-documentation-site.md)). Both call `build-site.py` |
| `install-hooks.sh` / `install-hooks.ps1` | Points git at `scripts/hooks/`, once per clone |
| `run-benchmarks.sh` / `run-benchmarks.ps1` | Runs the HTTP benchmarks for one framework ([benchmarks/](../benchmarks/README.md)) |
| `hooks/commit-msg` | Checks each commit message against [AGENTS.md section 10](../AGENTS.md#10-commits): a short subject, a short body, no AI co-authors (sh; Git for Windows runs it too) |
