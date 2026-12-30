# habits/gin

What people used to Gin write in Rath, and Rath's way. A Gin handler takes `*gin.Context`, binds the body with `c.ShouldBindJSON`, checks it with `binding` tags, and writes the answer with `c.JSON(status, …)`. A Rath handler gets its input already decoded and checked by the record's invariants, returns its result, and the route says the status. Gin's `:id` patterns are Rath's too.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-set-status-on-the-context](misuse-set-status-on-the-context.kav) | misuse | negative | `c.Status(201)`: the context has no `status`; the route says `status: 201` |
| [recipes-cors-default-is-off](recipes-cors-default-is-off.kav) | recipes | failure | `cors.Default()` allows every origin; Rath's CORS is off until `.cors(policy)` |
| [recipes-binding-tags-are-invariants](recipes-binding-tags-are-invariants.kav) | recipes | failure | `binding:"min=1,max=100"` becomes an `invariant`; a body breaking it is 422 |
| [usage: axum/misuse-fail-with-a-status-code](../axum/misuse-fail-with-a-status-code.kav) | misuse | usage | `c.AbortWithStatus(404)`: `fail ApiError.NotFound` |
| [usage: axum/recipes-arc-mutex-state-is-shared](../axum/recipes-arc-mutex-state-is-shared.kav) | recipes | usage | A `sync.Mutex` around package state: a `Shared` field of the app's state |
| [usage: express/recipes-route-order-does-not-matter](../express/recipes-route-order-does-not-matter.kav) | recipes | usage | Fixed text wins over `:id`, whatever the order |
