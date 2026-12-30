# Changelog

What changed in each version of Rath. Every package in this repository has the same version.

## 1.0.0 (not yet published)

The first release, for Kavach 1.1.0.

- **Framework (`rath`):** typed handlers whose input is checked by its type, problem-details errors, OpenAPI and Swagger UI from the types, sign-in by default (JWT, sealed session cookies, single sign-on), roles, CSRF protection, strict CORS, security headers, rate limits, idempotency keys, compression, TLS and mutual TLS, and `app.audit()`.
- **Foundation packages:** `url`, `router`, `problem`, `cors`, `config`, `auth`, `ratelimit`, `contract`, `client`, `realtime`, `paging`, `files`, `uploads`, `jobs` and `doctor`, each usable on its own.
- **Secure defaults for production** ([decision 0015](docs/decisions/0015-production-defaults.md)):
  - Attempts are counted per client address on every app: requests to public routes that change something, and failed sign-ins. Past 30 a minute (bursts of 10), 429. Change it with `app.attempt_limit(limit, proxies:)`.
  - `auth_session(key, still_valid:)` lets an app end a session before its cookie expires.
  - A request starts a trace of its own unless the app says `app.trace(follow: true)`.
  - A room keeps at most 4 members with one key (`join`, `follow` and `talk` take `key:`).
  - `rath.bearer` gives the token as a secret.
- **Hardening:** rate-limit buckets and idempotency keys are capped, so a flood of new names can't fill memory; IPv6 clients count by their `/64`; WebSockets refuse a plain-HTTP origin on the app's own host.
- **Docs:** a guide of 11 chapters, ending with [running in production](docs/guide/11-production.md); a starter template with a security-audit test.
- **License:** Apache-2.0 OR MIT.
