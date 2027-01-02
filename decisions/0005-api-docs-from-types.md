---
title: "0005. API docs come from the types; Swagger UI from a pinned CDN with integrity hashes"
nav_order: 5
parent: Decisions
---

{% raw %}
# 0005. API docs come from the types; Swagger UI from a pinned CDN with integrity hashes

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

Developers need API docs they can read, try and share: Swagger UI, Postman, generated clients. Hand-written specs drift from the code. A maintainer asked (2026-11-12) for OpenAPI and Swagger so teams can test the API and share it.

## Decision

- **OpenAPI 3.1 is made from the routes when the app starts:** each handler's input, result and error types through `json.schema`, `///` comments as descriptions, path pieces as path parameters, other fields as query parameters (`GET`, `DELETE`) or a JSON body (`POST`, `PUT`, `PATCH`), errors as problem details listing their codes, and the bearer requirement on routes that need sign-in.
- `.docs("/docs")` serves Swagger UI at `/docs` and the document at `/docs/openapi.json`. Like every route, they need sign-in unless `public: true`.
- **Swagger UI 5.17.14** is loaded from `cdn.jsdelivr.net` with **Subresource Integrity** hashes (SHA-384) and a strict content policy. Its setup is a script served by Rath, not inline. Tokens typed into it are not stored (`persistAuthorization: false`).
- Changing the version means new hashes, computed from the files (`openssl dgst -sha384 -binary file | openssl base64 -A`), and a line here.

## Rejected

- **Bundling Swagger UI into Rath now:** Kavach can't embed a file in an executable yet, so it would mean shipping files beside every service. Revisit when it can ([kavach-needs.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/kavach-needs.md)).
- **An unpinned CDN link:** a changed file would run in every docs page.
- **Generating code from a spec file:** the spec and the code would be two sources of truth.

## Consequences

- The docs page needs the CDN to be reachable; the JSON document does not.
- Handler summaries and examples need `json.describe` on a function value (Kavach need K3).

{% endraw %}
