---
title: "0020. Tenants"
nav_order: 20
parent: Decisions
---

{% raw %}
# 0020. Tenants

- **Status:** Accepted
- **Date:** 2026-12-31

## Context

Many services serve several customers from one app: each company, shop or team is a **tenant**, with its own data. The tenant usually shows in the address (`acme.example.com`) or a header (`x-tenant: acme`).

The common hole is tenant-hopping. A user of acme changes the address to `globex.example.com`, and handlers that trust the address show globex's data. Each handler has to compare the user's tenant with the request's, and one forgotten check is a data leak.

One busy tenant can also use up a rate limit that all tenants share.

## Decision

`app.tenants(by, known:)` names the tenant of each request:

```kavach
app.tenants(Tenancy.Subdomain(base: "example.com"), known: (name, s) => s.has_company(name))
```

- **Where it comes from:** `Tenancy.Subdomain(base:)`, the one piece of the host under `base`, or `Tenancy.Header(name:)`. A name is 1 to 63 lowercase letters, digits and `-`, as a DNS label. Anything else is no name.
- **404** for a request that names no tenant, or one that `known` (when given) says doesn't exist.
- **403** for a signed-in user whose `User.tenant`, which the app's `auth` function sets, isn't the request's tenant. This check runs after sign-in and before the handler, on every route.
- **Handlers** read the tenant as `ctx.tenant`.
- **Rate limits:** `throttle.By.Tenant` gives each tenant its own bucket.

## Rejected

- **The tenant from the token alone.** Then the address doesn't matter, and one user can't use two tenants' sites side by side. The address names the tenant, and the token says which one the user may use.
- **Filtering the database.** Rath doesn't own the queries. The guide says to filter by `ctx.tenant` in each one.
- **A user in several tenants.** `User.tenant` holds one. An app that needs more checks it in its handlers.

## Consequences

- Tenant-hopping is refused once, in the pipeline, not in each handler.
- `User` and `Ctx` have a new field, `tenant`. `throttle.By` has a new variant, `Tenant`.
- The query filter stays the app's job.

{% endraw %}
