---
title: "0017. Agent tools from routes"
nav_order: 17
parent: Decisions
---

{% raw %}
# 0017. Agent tools from routes

- **Status:** Accepted
- **Date:** 2026-12-31

## Context

AI agents call services through tools. The Model Context Protocol (MCP) is the common way to offer them: a client sends JSON-RPC messages (`initialize`, `tools/list`, `tools/call`) to one HTTP endpoint ("Streamable HTTP" in the MCP spec).

A Rath route already knows everything a tool needs: its input schema, its output schema, its summary from the handler's `///` comment, and who may call it. Without help, a team writes a second server for agents. It repeats the input checks, often skips the sign-in and roles, and drifts from the API.

The MCP spec also asks servers to check the `Origin` header, so that a web page can't reach a server through the user's browser (DNS rebinding).

## Decision

`app.mcp(tools)` serves the routes it names as MCP tools, at `/mcp` unless `path:` says otherwise:

```kavach
rath.new()
    .auth_jwt(keys, issuer, audience)
    .get("/orders/:id", find_order)
    .post("/orders", place_order, status: 201)
    .mcp(["GET /orders/:id", "POST /orders"])
```

- **Named, not all.** Only the routes listed become tools, by method and pattern. A name that is no typed route stops the app at start (`StartError.NoSuchRoute`). Raw routes can't be tools: they have no schema.
- **A tool call is a request to its route.** Its arguments fill the path's named pieces, then the query (`GET`, `DELETE`) or the JSON body (`POST`, `PUT`, `PATCH`). The request goes through the app itself, with the agent's own headers. So the route's sign-in, roles, callers, rate limit, deadline and input checks hold for an agent as for anyone else, and the call is logged under its route.
- **Each caller sees its own tools.** `tools/list` shows only the tools the caller may call: no tool that needs sign-in for an anonymous caller, and none whose roles or callers exclude them.
- **Sign-in by default.** The endpoint needs sign-in unless every tool's route is public.
- **Other sites are refused.** A request with an `Origin` header needs the app's CORS policy to allow that origin; otherwise 403.
- **Versions.** MCP 2025-11-25, 2025-06-18 and 2025-03-26. `initialize` answers with the client's version when it is one of these, and otherwise the newest. A request whose `mcp-protocol-version` header names another version gets 400.
- **Stateless.** No `mcp-session-id`. A `GET` on the endpoint gets 405, as the MCP spec allows for a server that sends no messages of its own.
- **Results.** A tool's answer is the route's answer: its JSON as text, and as `structuredContent` when the route's output is an object. A route's error answer (4xx, 5xx) is a result with `isError: true`, holding the problem details, so the agent can read why and try again.
- **Hints** come from the method: `GET` is read-only; `PUT` and `DELETE` may destroy; `GET`, `PUT` and `DELETE` are idempotent.
- **Counting.** The MCP request itself isn't counted by `rate_limit` or the attempt limit; each tool call it makes is, as a request to its route.

## Rejected

- **Every route a tool.** An agent would get delete and admin routes nobody chose to give it.
- **A flag on each route (`tool: true`).** It adds a parameter to every route method, and the list of what agents can do would be spread across the code. One list is easier to review.
- **Calling the handler directly.** It would skip the pipeline: sign-in, roles, limits and logs would each need a second copy.
- **Sessions and server-sent events.** Rath's tools answer at once, so they need neither. Notifications or long-running tools can add them later.
- **Using `kavach mcp`.** That is Kavach's tool for coding assistants, over standard input and output. It is not a library for servers.

## Consequences

- An agent gets the same API as every other client, with the same checks, and its tools can't drift from the routes.
- `StartError` has a new variant, `NoSuchRoute(route:)`.
- A tool call costs one extra pass through the app's pipeline: small next to the handler.
- MCP's resources and prompts aren't served. They can be added when someone needs them.

{% endraw %}
