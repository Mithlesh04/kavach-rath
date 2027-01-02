---
title: "4. API Docs"
nav_order: 4
parent: Guide
---

{% raw %}
# 4. API Docs

## Turn them on

```kavach
app.docs("/docs", title: "Orders", version: "1.0.0")
```

| URL | What |
|---|---|
| `/docs` | Swagger UI: read the API, **Authorize** with a token, **Try it out** on each route |
| `/docs/openapi.json` | The OpenAPI 3.1 document |

Like every route, the docs need sign-in unless you say `access: Access.Public`. A common pattern: public in development, signed-in (or off) in production, with `config` your settings record:

```kavach
const app = rath.app(store.new()).auth(sign_in)
const with_docs = if config.dev { app.docs("/docs", access: Access.Public) } else { app.docs("/docs") }
```

## What is in the document

All of it comes from your code, so it can't go out of date:

| From | Becomes |
|---|---|
| The route list | Paths and methods (`/orders/:id` is shown as `/orders/{id}`) |
| The input record | Path parameters; query parameters for `GET` and `DELETE`; a JSON request body for `POST`, `PUT`, `PATCH` |
| A handler's `///` comment | The operation's summary (its first sentence) and description |
| `///` comments on types and fields | Descriptions |
| Field types, optionals and defaults | Types, and which fields are required |
| The result type | The success answer's schema, with the route's status |
| The error type's variants | The problem answer, listing the codes it can carry |
| `access: Access.Public` or not | Whether the route needs a bearer token |

```kavach
/// Places an order. Gold is always out of stock.
fn create(input: NewOrder, ctx: Ctx<Shop>) -> Order ! OrderError { … }
```

Here the summary is "Places an order." and the description is the whole comment. A lambda given as a handler has no comment, so its route has no summary: name your handlers.

## Share the API

- **Postman, Insomnia, Bruno:** import `/docs/openapi.json` (by URL, or a saved copy).
- **Client code** for web, mobile and other services: any OpenAPI generator (TypeScript, Kotlin, Swift, Go) reads the document.
- **Review:** commit a copy of the document in pull requests that change routes, so reviewers see the API change as a diff:

  ```
  curl -s http://127.0.0.1:8080/docs/openapi.json > api/openapi.json
  ```

## A TypeScript client

A web or Node.js frontend gets typed calls from the same document, with two common packages: [openapi-typescript](https://openapi-ts.dev/) makes the types, and `openapi-fetch` makes the calls with them.

```
npm install openapi-fetch
npm install --save-dev openapi-typescript@7 typescript@5
npx openapi-typescript api/openapi.json -o src/shop.d.ts
```

```ts
import createClient from "openapi-fetch";
import type { paths } from "./shop";

const shop = createClient<paths>({ baseUrl: "https://api.example.com" });

const placed = await shop.POST("/orders", { body: { item: "soda", qty: 2 } });
if (placed.error) throw new Error(placed.error.code);   // problem details, typed
const found = await shop.GET("/orders/{id}", { params: { path: { id: placed.data.id } } });
```

Each route's input and output types come from your Kavach types: `qty: "two"` doesn't compile, and a union such as `Placed | Shipped` is `"Placed" | "Shipped"`. Make the types again whenever the document changes, for example in the same pull request. This was checked with openapi-typescript 7.13 and TypeScript 5: version 7 of openapi-typescript doesn't run with TypeScript 6 yet.

## Safety of the docs page

The page loads a pinned Swagger UI version from a CDN with integrity hashes, so a changed file is refused by the browser. It runs no inline script, its content policy allows calls only back to your API, and tokens typed into **Authorize** are not stored ([decision 0005](../decisions/0005-api-docs-from-types.html)).

## Retire a route

When a new version replaces a route, mark the old one. Do it after the routes and before `docs`:

```kavach
const since = try time.parse_moment("2026-12-01T00:00:00Z")
const sunset = try time.parse_moment("2027-06-30T00:00:00Z")

rath.new()
    .get("/v1/orders/:id", old_order)
    .get("/v2/orders/:id", get_order)
    .deprecate("GET /v1/orders/:id", since_ms: since, sunset_ms: sunset, link: "https://docs.example.com/v2")
    .docs("/docs")
```

The old route keeps working. Each of its answers says that it is going, in the standard headers that client libraries and gateways read:

```
deprecation: @1796083200
sunset: Wed, 30 Jun 2027 00:00:00 GMT
link: <https://docs.example.com/v2>; rel="deprecation"; type="text/html"
```

The API docs mark it `deprecated`. Each call is logged as `RetiredCalled`, with the caller's user id, so you can see who still uses it and tell them. Remove the route once the sunset date has passed. A route name the app doesn't have stops it at start, with `StartError.NoSuchRoute`.

{% endraw %}
