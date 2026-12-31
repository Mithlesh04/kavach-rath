# habits/express

What people used to Express write in Rath, and Rath's way. An Express app is middleware around `(req, res) => …` callbacks; a Rath handler is a plain function from one input record and a context to a result or an error ([decision 0002](../../../../docs/decisions/0002-handlers-take-one-record-and-a-context.md)), and the safe choices are already made ([decision 0003](../../../../docs/decisions/0003-secure-by-default.md)).

Some Express habits work in Rath as they are: `/orders/:id` patterns ([decision 0004](../../../../docs/decisions/0004-route-patterns-with-colon.md)) and a chain of `.get(…)` and `.post(…)` calls.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-module-array-as-store](misuse-module-array-as-store.kav) | misuse | negative | `const subscribers = []` pushed to by a handler: `cannot-change`; the list goes in the app's state as a `Shared` |
| [recipes-routes-need-sign-in](recipes-routes-need-sign-in.kav) | recipes | failure | A route without `access: Access.Public` in an app with no `auth`: the app refuses to start |
| [recipes-req-body-is-a-record](recipes-req-body-is-a-record.kav) | recipes | failure | `req.body` as any object, or one scalar: the input is a record, or the app refuses to start |
| [recipes-req-query-into-the-record](recipes-req-query-into-the-record.kav) | recipes | positive | `req.query` becomes the input record: typed, with defaults, other parameters ignored |
| [recipes-route-order-does-not-matter](recipes-route-order-does-not-matter.kav) | recipes | positive | `/products/featured` wins over `/products/:id` whatever the order |
| [recipes-error-handler-hides-the-stack](recipes-error-handler-hides-the-stack.kav) | recipes | failure | A server error is answered with its code only, never its fields or a stack |
| [usage: gin/misuse-set-status-on-the-context](../gin/misuse-set-status-on-the-context.kav) | misuse | usage | `res.status(201)`: the route says `status: 201` |
| [usage: gin/recipes-cors-default-is-off](../gin/recipes-cors-default-is-off.kav) | recipes | usage | `app.use(cors())`: CORS is off until a policy names the sites |
| [usage: fastapi/recipes-extra-fields-are-refused](../fastapi/recipes-extra-fields-are-refused.kav) | recipes | usage | `Object.assign(user, req.body)`: a body field the record doesn't have is refused |
| [usage: fastapi/recipes-depends-current-user-is-ctx-user](../fastapi/recipes-depends-current-user-is-ctx-user.kav) | recipes | usage | An auth middleware setting `req.user`: one `auth` function, `ctx.user` |
