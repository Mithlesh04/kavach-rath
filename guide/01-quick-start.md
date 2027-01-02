---
title: "1. Getting Started"
nav_order: 1
parent: Guide
---

{% raw %}
# 1. Getting Started

This chapter installs what you need, makes a project, and runs a service with two routes and API docs.

## What you need

| | |
|---|---|
| **Kavach 1.3.0 or later** | Rath is a library for the Kavach language. There is no separate Rath program to install: Kavach fetches Rath when it builds your project. |
| **Windows or Linux, x86-64** | Kavach has ready-built releases for these. On macOS, [build Kavach from source](https://github.com/Mithlesh04/kavach#macos); it isn't tested there yet. |
| **A linker** | Building a program needs one. On Windows, the Visual Studio Build Tools with the C++ workload; on Linux, a C compiler (`gcc` or `clang`). |
| **git** | Kavach uses it to fetch Rath from GitHub. |

## Install Kavach

Linux:

```sh
curl -fsSL https://raw.githubusercontent.com/Mithlesh04/kavach/main/scripts/install-kavach.sh | sh
```

Windows, in PowerShell:

```powershell
irm https://raw.githubusercontent.com/Mithlesh04/kavach/main/scripts/install-kavach.ps1 -OutFile install-kavach.ps1
powershell -ExecutionPolicy Bypass -File install-kavach.ps1
```

Each script installs the newest release, puts `kavach` on your `PATH`, and says if the linker is missing. Open a new terminal, then check:

```
kavach --version
```

It should print `kavach 1.3.0` or later. More ways to install are in [Kavach's README](https://github.com/Mithlesh04/kavach#install).

### The editor extension

The VS Code extension shows errors as you type, with hover, go to definition and completion. It isn't on the Marketplace yet; two commands install it from the release.

Linux:

```sh
curl -fsSL -o /tmp/kavach-vscode.vsix https://github.com/Mithlesh04/kavach/releases/latest/download/kavach-vscode.vsix
code --install-extension /tmp/kavach-vscode.vsix
```

Windows, in PowerShell:

```powershell
irm https://github.com/Mithlesh04/kavach/releases/latest/download/kavach-vscode.vsix -OutFile $env:TEMP\kavach-vscode.vsix
code --install-extension $env:TEMP\kavach-vscode.vsix
```

## Start a project

There are two ways. **From the template** gives a service laid out by feature, with settings, sign-in and tests: a good start for a real service. **By hand** gives the smallest service, and shows each piece; the rest of this chapter follows it.

### From the template

The template is in Rath's repository, so clone it once:

```sh
git clone https://github.com/Mithlesh04/kavach-rath
cd kavach-rath
sh scripts/new-service.sh ../my-api --git https://github.com/Mithlesh04/kavach-rath
cd ../my-api
cp .env.example .env
kavach test
```

On Windows, the third line is `powershell -File scripts/new-service.ps1 ..\my-api -Git https://github.com/Mithlesh04/kavach-rath`, and the fifth is `copy .env.example .env`.

With `--git`, the new service fetches Rath from GitHub, so the clone can be deleted. Without it, the service uses the Rath in your clone, which is handy if you change Rath itself. What the template holds is in [templates/service](https://github.com/Mithlesh04/kavach-rath/blob/main/templates/service/README.md).

### By hand

```
kavach new hello
cd hello
```

In `kavach.toml`, add Rath and grant it the network, which it needs to serve:

```toml
[dependencies]
rath = { git = "https://github.com/Mithlesh04/kavach-rath", branch = "main", dir = "packages/rath", can = ["Net"] }
```

- `dir` names Rath's folder in the repository, which holds several packages. `kavach add` has no way to name a folder yet, so write this line yourself.
- Kavach grants a dependency only the capabilities in its `can` list (Kavach spec 10.12), so you see exactly what Rath may do.
- This guide describes the next version, 1.1.0, which is on `main` and not yet released. Once it is, write `tag = "v1.1.0"` in place of `branch = "main"`, so every build gets the same code. Rath 1.0.0 (`tag = "v1.0.0"`) needs Kavach 1.1.0 and writes `public: true` where this guide writes `access: Access.Public`.

The first build fetches Rath and the packages it uses into `kavach_modules/`, which takes a few minutes; later builds use that copy. `kavach.lock` records the exact commit: commit it with your code.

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

Open `http://127.0.0.1:8080/docs` for Swagger UI. Each request is logged as one line, such as `INFO RequestDone(method: "GET", route: "/greet/:name", status: 200, …)`. Press `Ctrl+C` to stop.

While you work, `kavach run --watch src/main.kav` starts the service again each time you save a file of the project.

## What just happened

- Each handler is a plain function: **one input record and a context in, a result or an error out**.
- `:name` in the path fills the `name` field of `Greet`. A missing or wrong field is a 422 listing every problem, before your code runs.
- `access: Access.Public` is needed because **every route needs sign-in by default** (chapter 5). Without it, and without `.auth(…)`, the app refuses to start.
- The result is sent as JSON, with security headers and an `x-request-id`.
- `/docs` describes both routes from their types.

`ApiError` is Rath's ready-made error type. Chapter 3 shows your own.

The same service is in [examples/01-hello](../examples/01-hello.html).

## Test and build

```
kavach test
kavach build --release
```

- `kavach test` runs each function's examples and tests, then tests Kavach makes from your types and contracts. Chapter 8 tests handlers without a server.
- `kavach build --release` writes one executable, `.kavach/bin/hello` (`hello.exe` on Windows), with no runtime to install next to it. Warnings stop a release build. Chapter 11 covers running it in production.

## The project's files

```
hello/
├── kavach.toml        the package, and its dependencies with what each may use
├── kavach.lock        the exact commit of each dependency: commit it
├── .gitignore         made by `kavach new`: leaves out the three below
├── src/
│   └── main.kav       your code: builds the app and runs it
├── kavach_modules/    Rath and its packages, as fetched
└── .kavach/           build output
```

A service that grows gets a folder per feature: chapter 6 shows the layout, as the template uses it.

## Next steps

- [Chapter 2](02-handlers-and-input.html): input from the path, query and body, checked before your code runs.
- [Chapter 5](05-security.html): sign-in, roles and the routes anyone may call.
- [Examples](../examples/): working services, from two routes to a database, WebSockets and mutual TLS.
- [Packages](../api/): every package's API, also usable without Rath.

{% endraw %}
