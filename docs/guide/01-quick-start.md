# 1. Quick Start

## The quickest start

From a Rath checkout, `sh scripts/new-service.sh ../my-api` makes a service laid out by feature, with settings, sign-in and tests ([templates/service](../../templates/service/README.md)). The rest of this chapter builds one by hand.

## Add Rath to a project

```
kavach new hello
cd hello
```

In `kavach.toml`, add Rath and grant it the network, which it needs to serve:

```toml
[dependencies]
rath = { git = "https://github.com/Mithlesh04/kavach-rath", tag = "v1.0.0", dir = "packages/rath", can = ["Net"] }
```

Kavach grants a dependency only the capabilities in its `can` list (Kavach spec 10.12), so you see exactly what Rath may do.

## Write a service

`src/main.kav`:

```kavach
use rath
use rath.{Access, ApiError, Ctx, NoInput, NoState, StartError}

/// A greeting.
type Hello {
    message: String
}

/// Whom to greet: the `:name` piece of the path.
type Greet {
    name: String
}

/// Says hello.
fn hello(_: NoInput, ctx: Ctx<NoState>) -> Hello ! ApiError {
    Hello(message: "hello from Rath")
}

/// Greets someone by name.
fn greet(input: Greet, ctx: Ctx<NoState>) -> Hello ! ApiError {
    Hello(message: `hello, {input.name}`)
}

fn main() ! StartError uses Net {
    try rath.new()
        .get("/", hello, access: Access.Public)
        .get("/greet/:name", greet, access: Access.Public)
        .docs("/docs", access: Access.Public, title: "Hello")
        .run("127.0.0.1:8080")
}
```

## Run it

```
kavach run --native src/main.kav
curl http://127.0.0.1:8080/greet/anna          # {"message":"hello, anna"}
```

Open `http://127.0.0.1:8080/docs` for Swagger UI.

## What just happened

- Each handler is a plain function: **one input record and a context in, a result or an error out**.
- `:name` in the path fills the `name` field of `Greet`. A missing or wrong field is a 422 listing every problem, before your code runs.
- `access: Access.Public` is needed because **every route needs sign-in by default** (chapter 5). Without it, and without `.auth(…)`, the app refuses to start.
- The result is sent as JSON, with security headers and an `x-request-id`.
- `/docs` describes both routes from their types.

`ApiError` is Rath's ready-made error type. Chapter 3 shows your own.

The same service is in [examples/01-hello](../../examples/01-hello/README.md).
