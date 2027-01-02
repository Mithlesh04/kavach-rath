---
title: "0012. Optional sign-in on public routes"
nav_order: 12
parent: Decisions
---

{% raw %}
# 0012. Optional sign-in on public routes

- **Status:** Accepted
- **Date:** 2026-11-13

## Context

A route is either signed-in (the default, [decision 0003](0003-secure-by-default.html)) or `public: true`. A public route never looks at a token or a session cookie: its handler always sees `User(id: "")`.

Some pages are for everyone, but differ for someone signed in: a product page that shows "your last order", or a home page with the user's name. Today such a page must be public and fetch the personal part from a second, signed-in route.

Letting a public route see the user brings two risks:

- **CSRF:** a route that acts as the user of a session cookie needs the same cross-site check as a signed-in route ([decision 0007](0007-csrf-by-fetch-metadata.html)). Otherwise another site can make the browser send a request that acts as the user.
- **Shared caches:** a personal answer to a URL that is also public can be kept by a CDN or proxy and shown to the next visitor, with the first user's data.

## Options

1. **Keep it as it is.** Personal parts come from a second, signed-in route. Nothing new to get wrong, but one more request per page, and every app writes the split itself.
2. **A third kind of route,** beside signed-in and public. Rath tries the app's `auth`; if it finds a user, the handler gets them, and if not (no token, or a bad or expired one), the handler gets `User(id: "")`, as on a public route. Rath also:
   - runs the CSRF check whenever a session cookie was used, as on a signed-in route;
   - adds `vary: cookie, authorization` and `cache-control: private` to every answer of such a route, so no shared cache keeps it;
   - refuses, at start, `roles:` or `callers:` on it, as on a public route;
   - logs a bad or expired token (`SignInFailed`), but answers anyway.
3. **Option 2, but a bad or expired token gives 401,** and only a missing one gives an anonymous user. Mistakes show sooner, but a page breaks when a cookie expires, which is the most common case.

For the API shape of option 2:

- **(a)** Replace `public: Bool` by one field with three values, `access: Access.SignedIn` (the default), `Access.Public`, or `Access.Optional`. There can be no wrong mix of flags. Every `public: true` in examples and docs becomes `access: Access.Public`. Kavach has no users yet, so no shim is needed.
- **(b)** Keep `public: true`, and add `optional_user: true`, which needs `public: true`. Smaller change, but a wrong mix (`optional_user` without `public`) is refused only at start, not by the type.

## Recommendation

Option 2 with shape (a). Anonymous on a bad token matches what browsers expect of a public page. The CSRF check and the cache headers keep the two risks closed by default, and one `access` field reads better than two flags.

## Decision

Option 2 with shape (a), accepted by a maintainer on 2027-01-01: `access: Access.SignedIn` (the default), `Access.Public` or `Access.Optional`, in place of `public: Bool`.

## Consequences

If accepted: `routes.kav` and `pipeline.kav` change, `audit` treats an optional route like a signed-in one for CSRF, guide chapter 5 gets a section, and every `public: true` changes to the new field.

{% endraw %}
