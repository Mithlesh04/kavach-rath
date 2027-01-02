---
title: "0009. General-purpose libraries live in their own repositories"
nav_order: 9
parent: Decisions
---

{% raw %}
# 0009. General-purpose libraries live in their own repositories

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

The PostgreSQL driver started as `packages/pg` in this repository. A program can depend on one folder of a repository (`dir = "packages/pg"`), but it then fetches all of Rath, and the driver's releases follow Rath's. A maintainer decided (2026-11-12): "pg package should not be part of rath, otherwise any other program which requires pg will not be able to install pg".

## Decision

- **Libraries useful outside web services get their own repository:** database drivers first. PostgreSQL is now `kavach-postgres` (package `pg`), which depends on nothing but Kavach:

  ```toml
  [dependencies]
  pg = { git = "https://…/kavach-postgres", can = ["Net"] }
  ```

- **Rath's repository keeps** the framework and the web-specific foundation packages (routing, CORS, problem details, …), which other web frameworks can still use through `dir`.
- **Helpers such libraries share** belong in Kavach's standard library when broadly useful; until then a library keeps a small private copy rather than depending on Rath. Base64 went this way: Rath's `base64` package was replaced by Kavach's `std.base64` (2026-11-13).

## Rejected

- **Keeping `pg` in Rath and relying on `dir`:** every user of the driver would fetch the web framework, and a driver fix would wait for Rath's release.
- **One repository per Rath package:** web-specific packages change together with the framework; splitting them now would cost more than it gives. Revisit package by package, when a maintainer asks.

## Consequences

Rath's guide and examples depend on `kavach-postgres` like any other user. Changes to the driver's API are made there, and Rath's docs follow.

{% endraw %}
