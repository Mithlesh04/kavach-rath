---
title: "Home"
nav_order: 1
---

{% raw %}
# Rath
**Version 1.0.0**, for Kavach 1.1.0 · [What changed](changelog.html) · Apache-2.0 OR MIT

[Get started](guide/01-quick-start.html){: .btn .btn-primary .mr-2 } [Use cases](use-cases.html){: .btn .mr-2 } [API](api/){: .btn .mr-2 } [Examples](examples/){: .btn }


**Typed, fast and secure web services in [Kavach](https://github.com/mithlesh04/kavach).**

Rath (रथ, "chariot") is a backend framework, in the family of FastAPI, NestJS and Express. A handler is a plain function. Its input type is the validation, its types are the API docs, and the compiler checks what other frameworks leave to code review.

```kavach
use rath
use rath.{Access, Ctx, NoState, StartError, Status}

type NewOrder {
    item: String
    qty: Int

    invariant qty >= 1 and qty <= 100       // a broken rule is a 422 naming the field
}

type Order {
    id: String
    item: String
}

type OrderError = OutOfStock(item: String)

extend OrderError: Status {
    fn status(self) -> Int {
        match self {
            OrderError.OutOfStock(_) => 409,    // a new variant without a status won't compile
        }
    }
}

/// Places an order.
fn create(input: NewOrder, ctx: Ctx<NoState>) -> Order ! OrderError {
    Order(id: "o-1", item: input.item)
}

// `keys`: your identity provider's public keys (auth.jwk); `health`: a public handler
fn main() ! StartError uses Net {
    try rath.new()
        .auth_jwt(keys, "https://id.example.com", "shop")   // every route needs sign-in…
        .post("/orders", create, status: 201)
        .get("/health", health, access: Access.Public) // …unless it says public
        .docs("/docs")                        // OpenAPI + Swagger UI, from the types
        .run("0.0.0.0:8080")
}
```

## Why Rath

| | What you get |
|---|---|
| **Fast** | Native code with no garbage collector, so no GC pauses. Requests are spread over every core. The server holds each client to size and time limits by default. |
| **Secure by default** | Sign-in is required unless a route says `public`. Unknown body fields are refused (no mass assignment). Path tricks (`..`, `%2F`) are refused. CORS is strict and unsafe policies stop the app from starting. Errors never show internals. Secrets can't be logged. Each dependency gets only the capabilities you grant it. |
| **Easy to write** | No decorators, no dependency-injection container, no hand-written validation, no separate API spec. Handlers are tested by calling them. Swagger UI comes from the types. |

The full design is in [docs/design/](design/). How to use Rath is in [docs/guide/](guide/), also on the [documentation site](https://mithlesh04.github.io/kavach-rath/).

## Status

Version 1.0.0, [released](https://github.com/Mithlesh04/kavach-rath/releases/tag/v1.0.0) 2026-12-31. The next version needs Kavach 1.3.0 or later. Every example is built as a native executable and checked against real HTTP, WebSocket and event-stream clients, with HTTP/2 between two services (`scripts/check-examples.sh`); TLS, HTTP/2 over TLS and mutual TLS were checked natively too, and about 720 checks pass in `kavach test`. Before a deploy, read [guide chapter 11](guide/11-production.html).

| Area | What there is |
|---|---|
| APIs | Typed handlers, input from path, query and body checked by types and invariants, problem-details errors, OpenAPI and Swagger UI |
| Security | Sign-in by default (JWT, sealed session cookies, roles), CSRF protection, strict CORS, security headers, TLS and mutual TLS, `app.audit()` |
| Services | Contracts shared by a service and its callers, typed calls with typed errors, internal tokens, caller allow-lists, safe retries |
| Real time | WebSockets and server-sent events with typed messages |
| Data | Typed settings (`config`); PostgreSQL through the separate [`kavach-postgres`](decisions/0009-general-libraries-in-their-own-repositories.html) |

Not yet fast enough: Kavach's HTTP server is the ceiling today ([benchmarks](https://github.com/Mithlesh04/kavach-rath/blob/main/benchmarks/README.md)). See the [roadmap](roadmap.html) and the [to-do list](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/todo.md); what Rath needs from Kavach is in [docs/kavach-needs.md](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/kavach-needs.md).

## Repository map

| Folder | What is in it |
|---|---|
| [packages/](api/) | The framework (`rath`) and the foundation packages it is built from, each usable on its own |
| [examples/](examples/) | Small services that show how to use Rath |
| [benchmarks/](https://github.com/Mithlesh04/kavach-rath/blob/main/benchmarks/README.md) | Rath against other frameworks, measured the same way |
| [templates/](https://github.com/Mithlesh04/kavach-rath/blob/main/templates/README.md) | Starting points for new services, kept working |
| [tests/](https://github.com/Mithlesh04/kavach-rath/blob/main/tests/README.md) | Usage tests: every way to use every package, written to run later and to teach AI models |
| [docs/](https://github.com/Mithlesh04/kavach-rath/blob/main/docs/README.md) | Vision, roadmap, design, user guide and decision records |
| [scripts/](https://github.com/Mithlesh04/kavach-rath/blob/main/scripts/README.md) | Repository checks (`check-repo.sh` and its `.ps1` twin) |

## Install and start a service

Rath is a library: install [Kavach](https://github.com/Mithlesh04/kavach#install) 1.3.0 or later, and Kavach fetches Rath when it builds your project. Add it to a project's `kavach.toml`:

```toml
[dependencies]
rath = { git = "https://github.com/Mithlesh04/kavach-rath", branch = "main", dir = "packages/rath", can = ["Net"] }
```

Or start from the template, a service laid out by feature with settings, sign-in and tests:

```
git clone https://github.com/Mithlesh04/kavach-rath
cd kavach-rath
sh scripts/new-service.sh ../my-api --git https://github.com/Mithlesh04/kavach-rath
```

On Windows: `powershell -File scripts/new-service.ps1 ..\my-api -Git https://github.com/Mithlesh04/kavach-rath`. [Guide chapter 1](guide/01-quick-start.html) has each step: what you need, the editor extension, running, testing and building.

## Working on Rath

Read [AGENTS.md](https://github.com/Mithlesh04/kavach-rath/blob/main/AGENTS.md) first: it holds the rules for people and AI sessions alike.

```
kavach test                              # every package and example (a workspace, spec 10.14)
sh scripts/check-repo.sh                 # file length and links; Windows: scripts/check-repo.ps1
```

Security problems: see [SECURITY.md](security.html).

## License

Rath is under the Apache License 2.0 or the MIT license, at your choice ([LICENSE-APACHE](https://github.com/Mithlesh04/kavach-rath/blob/main/LICENSE-APACHE), [LICENSE-MIT](https://github.com/Mithlesh04/kavach-rath/blob/main/LICENSE-MIT)), as Kavach is. What changed in each version is in [CHANGELOG.md](changelog.html).

{% endraw %}
