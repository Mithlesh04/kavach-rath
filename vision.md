---
title: "Vision"
nav_order: 11
---

{% raw %}
# Vision

## The problem

Backend developers lose most of their time to the same problems, whatever framework they use.

| Area | What goes wrong today |
|---|---|
| Structure | Express has none, so each team invents one. NestJS has a lot: modules, providers, decorators, a dependency-injection container, circular-dependency errors and slow starts. FastAPI apps grow into one huge file. |
| Validation | Written twice: once as types, once as validation rules (class-validator, Joi, Pydantic). The two drift apart. |
| API docs | Written by hand or by decorators, and out of date as soon as the code changes. |
| Errors | Each route answers errors in its own shape. Stack traces and SQL leak into answers. |
| Async | One blocking call freezes a Node or FastAPI server. A missing timeout lets a slow service hang everything. |
| Security | Routes left open by mistake, users reading other users' data, mass assignment, injection, CORS that trusts any site, secrets in logs, risky dependencies. |
| Speed and memory | Garbage-collector pauses hurt slow-request times. Python needs many processes; Node uses one core. Uploads held whole in memory. |
| Testing | Mocking the container, starting a server for each test, error paths never tested. |

Most of what code reviewers write is about these: "missing auth check", "validate this input", "add a timeout", "don't log the token", "this error leaks internals". A reviewer has to remember every rule, every time.

## The idea

Make the compiler and the framework check these rules, so reviewers can look at business logic instead.

Kavach makes this possible. Its types turn into JSON schemas, its contracts (`invariant`, `require`) are checked when a request is decoded, its errors are values a `match` must cover, capabilities say what code may touch, secrets can't be logged, and it compiles to native code with no garbage collector.

## Three promises

Rath must keep all three. Without them there is no reason to choose it over existing frameworks.

1. **Fast.** Native code, every core, no GC pauses, limits on every client. Speed is measured against Fastify, NestJS, FastAPI, Gin, Axum and ASP.NET Core, and the numbers are published ([design/performance.md](design/performance.html)).
2. **Secure by default.** The safe choice is the default one. An unsafe choice is written out where a reviewer can see it (`access: Access.Public`), or the app refuses to start ([design/security-model.md](design/security-model.html)).
3. **Easy to write.** A handler is a function. Its types are its validation and its documentation. Tests call it directly. No decorators, no container, no code generation.

## Who it is for

- Teams building APIs and services that today use Node.js (Express, Fastify, NestJS), Python (FastAPI, Flask, Django) or Go.
- Companies that need many services talking to each other safely ([design/services.md](design/services.html)).
- Latency-sensitive systems such as trading, through Rath's "fast lane" ([design/performance.md](design/performance.html#the-fast-lane)).

## What Rath will not do

- **No magic.** No decorators, no runtime reflection, no hidden wiring. If it happens, it is in the code.
- **No silent fixes.** Ambiguous input is refused, not repaired.
- **No unsafe defaults for convenience.** Convenience comes from good types, not from turning checks off.

{% endraw %}
