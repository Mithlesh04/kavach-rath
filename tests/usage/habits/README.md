# habits

What people used to other web frameworks write when they first write Rath, and Rath's way. One folder per framework. Each `misuse` case is code a developer from that framework really writes; Kavach refuses it when compiling, with the code [Kavach spec 13.6](https://github.com/Mithlesh04/kavach/blob/main/docs/spec/13-ai-tooling.md#136-errors-that-carry-their-fix) gives it, and its `Fix:` is Rath's way. Each `recipes` case is a habit that compiles but where Rath does something else than the other framework, mostly a secure default ([decision 0003](../../../docs/decisions/0003-secure-by-default.md)): the case shows what Rath does, and its `About:` says what the other framework would have done.

A case's `Item:` is the Rath item the habit is about (`rath.App.post`, `rath.Status`), so the dataset ties each habit to the API it teaches. A habit refused only while running (a 401, a 422, an app that won't start) is a `recipes` case printing the answer, not a `misuse` case. A habit two frameworks share is written once and linked from the other framework's README. Habits the docs don't settle are under [Open questions](#open-questions), not guessed.

| Item | Kind | Cases | About |
|---|---|---|---|
| [express](express/README.md) | misuse, recipes | 6 | A module-level array as a store, open routes, `req.body` as any object, `req.query`, route order, stacks in 500s |
| [fastapi](fastapi/README.md) | misuse, recipes | 4 | One parameter per value, `{item_id}` paths, `Depends(get_current_user)`, extra fields dropped |
| [django](django/README.md) | misuse, recipes | 4 | `is_authenticated`, trailing slashes in patterns and requests, `DEBUG = True` |
| [flask](flask/README.md) | misuse, recipes | 3 | `return body, 201`, `<int:id>`, `request.form` |
| [spring](spring/README.md) | misuse, recipes | 3 | `@ResponseStatus` exceptions, `@PreAuthorize`, `@PathVariable` beside `@RequestBody` |
| [gin](gin/README.md) | misuse, recipes | 3 | `c.Status(201)`, `cors.Default()`, `binding` tags |
| [axum](axum/README.md) | misuse, recipes | 3 | `Err(StatusCode::NOT_FOUND)`, extractors, `Arc<Mutex<…>>` state |
| [nestjs](nestjs/README.md) | recipes | 3 | A global guard with `@Public()`, injected services, `enableCors` with `*` and credentials |
| [rails](rails/README.md) | misuse, recipes | 3 | `current_user`, `params.require(:order)`, `protect_from_forgery` |
| [aspnet](aspnet/README.md) | misuse, recipes | 3 | `User.IsInRole`, `UseHsts()`, `AddProblemDetails()` |

ORM habits (Active Record, Django's ORM, JPA, Entity Framework) are out of scope: Rath has no database item. Middleware Rath builds in, such as rate limits and request ids, is tested in the owning package's group.

## Which code a habit gets

| Habit | Code | Where |
|---|---|---|
| A module constant changed by a handler (`orders.push(…)`) | `cannot-change` | Kavach 1.13 |
| A handler of another shape; an error type without `Status`; `fail 404`; a tuple returned for `(body, status)` | `type-mismatch` | Kavach 13.6, guide 3 |
| A field or method `User` or `Ctx` doesn't have (`is_authenticated`, `current_user`, `is_in_role`, `status`) | `no-field`, `no-method` | Kavach 13.6 |

## Open questions

Answered 2027-01-01: a habit case names the Rath item ([format.md](../format.md)); an input that isn't a record, `Json`, a dict or a lone `Int`, is refused when the app starts with `StartError.NotARecord` ([express/recipes-req-body-is-a-record](express/recipes-req-body-is-a-record.kav), guide 2); `{id}`, `<int:id>` and `[id]` pieces are refused with `BadName` ([fastapi/recipes-braces-in-the-path-are-refused](fastapi/recipes-braces-in-the-path-are-refused.kav)); an invariant's path is `""` (guide 2 corrected); and guide 5 says a preflight to an app with no policy gets 403.

The rest wait for Kavach's spec or a maintainer. Each has a proposed answer; cases wait for the decision.

- **A handler without `! E`** (`fn hello(_: NoInput, ctx) -> Hello`, as Express and Flask views never declare errors): Kavach's spec doesn't say whether it fits `fn(P, Ctx<S>) -> R ! E`, or which code refuses it.
- **Exceptions:** `raise HTTPException(404)`, `throw new NotFoundException()`, `throw ResponseStatusException(…)`. Kavach has no exceptions, but its spec gives no code for `throw` and `raise` (an open question in Kavach's own habits group). Proposed `not-kavach`, "`fail` with the handler's error type".
- **Decorators and attributes:** `@app.get("/")`, `@Get(':id')`, `@login_required`, `[HttpGet("{id}")]`, `[Authorize]`. Kavach's spec gives no code for them. Proposed `not-kavach`, "list the route with `.get(…)` where the app is built".
- **`async` handlers** (`async def`, NestJS and ASP.NET `async` methods): Kavach's spec says there is no `async`, but not what writing it gives (an open question in Kavach's own habits group).
- **A `Shared` in a module constant** (`const visits = Shared(0)`, the Express or Gin habit of a package-level counter): Kavach 1.13 makes it an error but 13.6 gives it no code. Proposed: `wrong-place`.
- **[Decision 0012](../../../docs/decisions/0012-optional-sign-in-on-public-routes.md)** (Proposed): if it is accepted with shape (a), every `public: true` in these cases becomes `access: Access.Public`, and Django's `is_authenticated` habit gets a route with an optional user.
