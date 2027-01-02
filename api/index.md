---
title: "API"
nav_order: 4
has_children: true
---

{% raw %}
# Packages

Rath is built from foundation packages that any library or framework can use, and the framework that puts them together ([decision 0001](../decisions/0001-own-repository-two-layers.html)). Foundation packages never use `rath`.

| Package | Layer | What it does | Capabilities |
|---|---|---|---|
| [url](url.html) | Foundation | Percent-encoding and query strings | none |
| [router](router.html) | Foundation | Which route answers a method and path; refuses unsafe paths | none |
| [problem](problem.html) | Foundation | Error answers as problem details (RFC 9457) | none |
| [cors](cors.html) | Foundation | Cross-origin policies: checking, matching, preflight answers | none |
| [config](config.html) | Foundation | Typed settings from the environment, every problem at once | `Env` |
| [auth](auth.html) | Foundation | Signed tokens (JWT), sealed session cookies, API keys, single sign-on (OpenID Connect) | none |
| [ratelimit](ratelimit.html) | Foundation | Token buckets, `RateLimit` headers, the client behind trusted proxies | none |
| [contract](contract.html) | Foundation | Routes as values with their types, shared by a service and its callers | none |
| [paging](paging.html) | Foundation | Capped page sizes and sealed cursors | none |
| [files](files.html) | Foundation | Static files from a folder (safe paths, no hidden files, `etag` and 304) | `Fs.read` |
| [uploads](uploads.html) | Foundation | Safe uploads from forms (random names, kinds by their first bytes, capped) | `Fs`, `Net` |
| [realtime](realtime.html) | Foundation | WebSockets and server-sent events with typed messages, origin-checked; rooms | `Net` |
| [jobs](jobs.html) | Foundation | Background jobs: typed handlers, retries with backoff, leases; a queue in memory or your database (the outbox pattern) | `Net`, `Clock`, `Random` |
| [client](client.html) | Foundation | Calling a service through its contract, typed results and errors, safe retries | `Net`, `Clock`, `Random` |
| [doctor](doctor.html) | Foundation | A Linux machine's settings for a service: what to change, and the command (`rath doctor`'s checks) | `Fs.read` |
| [rath](rath.html) | Framework | Apps, typed handlers, sign-in, API docs, the request pipeline | `Net` |

Use one from another project with a git dependency and its folder:

```toml
[dependencies]
router = { git = "https://github.com/Mithlesh04/kavach-rath", tag = "v1.0.0", dir = "packages/router" }
```

{% endraw %}
