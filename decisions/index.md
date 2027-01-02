---
title: "Decisions"
nav_order: 7
has_children: true
---

{% raw %}
# Decision Records

One file per important decision: what was decided, why, and what was rejected.

## Index

| # | Decision | Status |
|---|---|---|
| [0001](0001-own-repository-two-layers.html) | Rath lives in its own repository, in two layers of packages | Accepted |
| [0002](0002-handlers-take-one-record-and-a-context.html) | A handler takes one input record and a context | Accepted |
| [0003](0003-secure-by-default.html) | Secure by default: sign-in, strict input, strict CORS | Accepted |
| [0004](0004-route-patterns-with-colon.html) | Route patterns are written `/orders/:id` | Accepted |
| [0005](0005-api-docs-from-types.html) | API docs come from the types; Swagger UI from a pinned CDN with integrity hashes | Accepted |
| [0006](0006-services-talk-over-mutual-tls.html) | Services talk over mutual TLS, with short-lived signed internal tokens | Proposed |
| [0007](0007-csrf-by-fetch-metadata.html) | Cookie sign-in is protected from CSRF by Fetch Metadata and Origin, not tokens | Accepted |
| [0008](0008-benchmarks-open-model.html) | Benchmarks: an open load model, every framework at its best, results published | Accepted |
| [0009](0009-general-libraries-in-their-own-repositories.html) | General-purpose libraries live in their own repositories | Accepted |
| [0010](0010-a-starter-template.html) | New services start from a tested template | Accepted |
| [0011](0011-single-sign-on-in-the-framework.html) | Single sign-on in the framework: two routes, a sealed flow cookie, keys cached | Proposed |
| [0012](0012-optional-sign-in-on-public-routes.html) | Optional sign-in on public routes, with CSRF checks and private caching | Accepted |
| [0013](0013-background-jobs-on-a-queue-interface.html) | Background jobs on a queue interface: typed handlers, leases, retries; the outbox in the app's database | Proposed |
| [0014](0014-usage-test-corpus.html) | Usage tests: every way to use every item, in Kavach's corpus format | Accepted |
| [0015](0015-production-defaults.html) | Production defaults: attempt limits, a session check, own traces, room caps, a secret bearer token | Accepted |
| [0016](0016-documentation-site.html) | A documentation site built from the docs, on GitHub Pages | Accepted |
| [0017](0017-agent-tools-from-routes.html) | Agent tools from routes: the routes an app names served over MCP, each call through the app | Accepted |
| [0018](0018-webhooks-both-ways.html) | Webhooks both ways: signatures in `auth.webhook`, `app.webhook` routes, deliveries as jobs | Accepted |
| [0019](0019-passkeys.html) | Passkeys: registration and sign-in checked from the browser's JSON form, no CBOR; TOTP waits for HMAC-SHA-1 | Accepted |
| [0020](0020-tenants.html) | Tenants: named by subdomain or header; a user of another tenant gets 403; a rate limit each | Accepted |

## Template

```markdown
# NNNN. Title

- **Status:** Proposed | Accepted | Replaced by NNNN
- **Date:** YYYY-MM-DD

## Context
What problem, and what constraints.

## Decision
What we chose, with a short example.

## Rejected
The other options, and why not.

## Consequences
What gets easier, what gets harder.
```

{% endraw %}
