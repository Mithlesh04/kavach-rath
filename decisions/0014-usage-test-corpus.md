---
title: "0014. Usage tests: every way to use every item, in Kavach's corpus format"
nav_order: 14
parent: Decisions
---

{% raw %}
# 0014. Usage tests: every way to use every item, in Kavach's corpus format

- **Status:** Accepted
- **Date:** 2026-12-08

## Context

Rath's tests today are `example` clauses, contracts and `test` blocks next to the code. They check that each package works. They don't list every way a developer, or an AI model, would use each item: every option of a route, every limit, every attack, every pair of features together.

A maintainer asked for exactly that: every combination, in a form that can grow to millions of cases, and that can also teach AI models to write Rath.

Kavach has already solved this for the language ([Kavach decision 0189](https://github.com/Mithlesh04/kavach/blob/main/docs/decisions/0189-usage-test-corpus.md)). It has one small program per case, a header with a plain sentence saying what the case shows, and tables and matrices that expand to many cases. The path of each case is its ID. Kavach's repo tool `kavach-usage-corpus` (not part of the shipped `kavach` command) will run these cases, list what is missing, and export them as a dataset.

## Decision

Rath keeps a usage-test corpus in `tests/usage/`, in **Kavach's format, unchanged**, plus three things a library needs:

1. **A base project.** Every case runs as a project whose `kavach.toml` depends on every Rath package. That file, [tests/usage/project.toml](https://github.com/Mithlesh04/kavach-rath/blob/main/tests/usage/project.toml), is written once, so no case repeats it.
2. **The `attack` category.** Correct app code meets hostile input, and Rath must refuse it. Every security rule ([AGENTS.md section 4](https://github.com/Mithlesh04/kavach-rath/blob/main/AGENTS.md#4-security-rules)) gets `attack` cases.
3. **Shared HTTP values** in [tests/usage/values.toml](https://github.com/Mithlesh04/kavach-rath/blob/main/tests/usage/values.toml): methods, statuses, headers and attack strings, each written once, which tables and matrices read.

The expected result comes from Rath's design, guide and the package's own contracts, never from a run.

```
tests/usage/router/add/basic-one-route.kav
tests/usage/cors/policy/attack-null-origin.kav
tests/usage/rath/pipeline.matrix.toml        method × auth × body × limit
```

## Rejected

- **A format of Rath's own.** It would need its own runner, indexes and export. Kavach's tool will do all of this for Kavach's corpus. Reusing the format means Rath gets the tool for free.
- **More `test` blocks next to the code.** They would make `kavach test` slow, and they can't be exported as a dataset with a sentence per case.
- **Generated files on disk.** Matrices are expanded by the tool when it runs them, so a million combinations stay a few hundred files in git.

## Consequences

- The corpus is written now and **not run** until a maintainer frees the machines and Kavach's `kavach-usage-corpus` tool can read it (K49 in [kavach-needs.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/kavach-needs.md)).
- Until the tool exists, nothing checks a case. The rules in [tests/usage/format.md](https://github.com/Mithlesh04/kavach-rath/blob/main/tests/usage/format.md) are kept by hand.
- When a package changes, its cases change with it, as its `example` clauses do now.

{% endraw %}
