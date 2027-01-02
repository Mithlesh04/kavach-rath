---
title: "0001. Rath lives in its own repository, in two layers of packages"
nav_order: 1
parent: Decisions
---

{% raw %}
# 0001. Rath lives in its own repository, in two layers of packages

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

Rath is a web framework for Kavach. A maintainer asked (2026-11-12) for it to live apart from the language, and for its common parts to be packages that other libraries and frameworks can use later.

## Decision

- Rath has its own repository, `rath`, a Kavach workspace (Kavach spec 10.14): one `kavach.lock` and one `kavach_modules/` at the root, `kavach test` at the root tests everything.
- **Foundation packages** (`url`, `router`, `problem`, `cors`, and later `config`, `auth`, `sql`, …) never use the `rath` package. Each is usable alone.
- **The framework**, `packages/rath`, puts them together.
- Foundation packages are pure unless they need a capability, and say which in their README. Users grant capabilities per package in `kavach.toml`:

```toml
[dependencies]
rath = { git = "https://…/rath", dir = "packages/rath", can = ["Net"] }
cors = { git = "https://…/rath", dir = "packages/cors" }     # pure: no capabilities
```

## Rejected

- **One package with everything:** other frameworks could not reuse the router or the CORS rules without taking all of Rath.
- **One repository per package:** changes across packages would need several pull requests and version bumps.
- **Rath inside the Kavach repository:** it would tie Rath's releases to the language's, and mix framework opinions into the standard library.

## Consequences

A foundation package can't use Rath's types (`Ctx`, `User`). When one needs something from Rath, the shared part moves down into a foundation package.

{% endraw %}
