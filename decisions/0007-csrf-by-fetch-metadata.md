---
title: "0007. Cookie sign-in is protected from CSRF by Fetch Metadata and Origin, not tokens"
nav_order: 7
parent: Decisions
---

{% raw %}
# 0007. Cookie sign-in is protected from CSRF by Fetch Metadata and Origin, not tokens

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

With cookie sign-in, a browser sends the cookie on every request to the site, including requests a page on another site makes it send (cross-site request forgery, CSRF). The classic defence is a token in every form and request, which every client must fetch and echo, and which is easy to forget on one route. Browsers now send headers a page can't forge: `sec-fetch-site` (Fetch Metadata) and `origin` on every unsafe request.

## Decision

When an app signs in with `auth_session`, every request to a route that needs sign-in with an unsafe method (`POST`, `PUT`, `PATCH`, `DELETE`) is refused with 403 when it comes from another site:

1. With an `origin` header: allowed when its host is the request's `host`, or when the app's CORS policy allows that origin with credentials; refused otherwise.
2. Without `origin`, with `sec-fetch-site`: allowed for `same-origin` and `none` (typed by the user); refused for `same-site` and `cross-site`.
3. With neither: allowed. Browsers send at least one of them on unsafe requests, so such a request isn't from a browser, and carries no cookie the user didn't mean to send.

`GET`, `HEAD` and `OPTIONS` are never refused: they must not change anything (HTTP's rule). Session cookies are also `SameSite=Lax`, `HttpOnly` and `Secure` by default, a second layer.

Apps that sign in with bearer tokens (`auth_jwt`) are not affected: a browser never adds a bearer token on its own.

## Rejected

- **Synchronizer tokens:** every client must fetch and send them; one route that forgets is a hole; APIs used by scripts and mobile apps have to carry them for nothing.
- **Double-submit cookies:** weaker than Fetch Metadata when a subdomain can set cookies, and the same burden on clients.
- **`SameSite` alone:** `Lax` still lets top-level `GET` through and is not supported the same way by every browser; `Strict` breaks sign-in from links.

## Consequences

- A `GET` route must never change data; reviewers check this (guide chapter 5).
- `same-site` requests (a sibling subdomain) are refused unless the CORS policy allows that origin with credentials, since a sibling subdomain can be less trusted than the app.
- Very old browsers that send neither header are treated like non-browser clients; `SameSite` cookies are their protection.

{% endraw %}
