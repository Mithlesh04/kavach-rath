---
title: "12. Agent tools"
nav_order: 12
parent: Guide
---

{% raw %}
# 12. Agent tools

AI agents use services through **tools**. With one line, Rath serves your routes as tools over the Model Context Protocol (MCP), the protocol that Claude, ChatGPT, VS Code and most agent frameworks speak. The design is in [decision 0017](../decisions/0017-agent-tools-from-routes.html).

## Serve routes as tools

Name the routes an agent may use:

```kavach
use rath
use rath.{ApiError, App, AuthError, Ctx, NoState, User}

type OrderId {
    id: Int
}

type Order {
    id: Int
    item: String
}

/// Finds an order by its id.
fn find_order(input: OrderId, ctx: Ctx<NoState>) -> Order ! ApiError {
    if input.id != 7 {
        fail ApiError.NotFound
    }
    Order(id: 7, item: "muffin")
}

/// A stand-in for real sign-in, such as `auth_jwt` (chapter 5).
fn check(r: Request, _: NoState) -> User ! AuthError {
    const token = reveal(rath.bearer(r) ?? fail AuthError.Missing)
    if token != "t-anna" {
        fail AuthError.Invalid(reason: "unknown token")
    }
    User(id: "anna")
}

fn service() -> App<NoState> {
    rath.new()
        .auth(check)
        .get("/orders/:id", find_order)
        .mcp(["GET /orders/:id"])
}
```

The agent connects to `https://your-host/mcp` and sees one tool, `get_orders_id`. Its description is the handler's `///` comment, and its input schema is the type `OrderId`. A call with `{"id": 7}` answers with the order as structured content.

`mcp` takes two more settings:

| Setting | Default | What |
|---|---|---|
| `path` | `"/mcp"` | Where the endpoint is |
| `name` | the API's title (`App.docs`) | The server's name, as the agent shows it |

## What an agent can and can't do

A tool call is a request to its route, sent through your app with the agent's own headers. So everything that protects the route protects the tool:

- **Sign-in and roles.** The agent signs in as a user, with the same bearer token or session as any client. A route with `roles: ["support"]` is a tool only for a user with that role.
- **Input checks.** Types, invariants and unknown fields work as for any request. `{"qty": 0}` against `invariant qty > 0` fails, and so does `{"price": 0}` sent to a record without `price`.
- **Limits.** The route's rate limit, the attempt limit and the caller's deadline hold for each call.
- **Logs.** Each call is logged under its route, like any request.

Rath also adds these rules for agents:

- **Only the routes you name are tools.** A route not in the list can't be called through `/mcp`, whoever asks. A name that matches no typed route stops the app at start, with `StartError.NoSuchRoute`.
- **Each caller sees only its own tools.** `tools/list` leaves out the tools the caller may not call.
- **The endpoint needs sign-in**, unless every tool's route is public.
- **Web pages are refused** unless your CORS policy allows their origin. This stops a page in the user's browser from reaching a server on their machine (DNS rebinding).

When the route fails, the tool's result has `isError: true` and holds the problem details. For example, `NotFound` for `{"id": 9}`. The agent reads why and can try again.

## Hints

Each tool tells the agent whether it changes anything, from its method:

| Method | Read-only | May destroy | Safe to repeat |
|---|---|---|---|
| `GET` | yes | no | yes |
| `POST`, `PATCH` | no | no | no |
| `PUT` | no | yes | yes |
| `DELETE` | no | yes | yes |

Agents use these to ask the user before a call that changes things. A `POST` that is not safe to repeat can take an `idempotency-key` header, when the app uses `app.idempotency()` ([chapter 5](05-security.html)).

## Testing

Test the tools as you test routes ([chapter 8](08-testing.html)): send JSON-RPC messages with `rath.request`.

```kavach
test "an agent finds an order" {
    const app = service().ready() catch e => panic(`{e}`)
    const r = app.handle(rath.request("POST", "/mcp", token: "t-anna",
        body: `\{"jsonrpc":"2.0","id":1,"method":"tools/call","params":\{"name":"get_orders_id","arguments":\{"id":7}}}`))
    assert (r.body.text() ?? "").contains(`"isError":false`)
}
```

`app.audit()` checks the endpoint along with the other routes.

## What is not served yet

- MCP's resources and prompts: only tools.
- Sessions (`mcp-session-id`) and messages the server sends by itself. A `GET` on the endpoint gets 405. Rath's tools answer at once, so they don't need these.

{% endraw %}
