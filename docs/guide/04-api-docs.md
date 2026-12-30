# 4. API Docs

## Turn them on

```kavach
app.docs("/docs", title: "Orders", version: "1.0.0")
```

| URL | What |
|---|---|
| `/docs` | Swagger UI: read the API, **Authorize** with a token, **Try it out** on each route |
| `/docs/openapi.json` | The OpenAPI 3.1 document |

Like every route, the docs need sign-in unless you say `public: true`. A common pattern: public in development, signed-in (or off) in production, with `config` your settings record:

```kavach
const app = rath.app(store.new()).auth(sign_in)
const with_docs = if config.dev { app.docs("/docs", public: true) } else { app.docs("/docs") }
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
| `public: true` or not | Whether the route needs a bearer token |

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

## Safety of the docs page

The page loads a pinned Swagger UI version from a CDN with integrity hashes, so a changed file is refused by the browser. It runs no inline script, its content policy allows calls only back to your API, and tokens typed into **Authorize** are not stored ([decision 0005](../decisions/0005-api-docs-from-types.md)).
