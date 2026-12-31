# habits/fastapi

What people used to FastAPI write in Rath, and Rath's way. FastAPI is the closest framework to Rath: typed input, docs made from the types. The differences are in the details: one input record instead of one parameter per value, `:name` path pieces instead of `{name}`, one `auth` function instead of `Depends` on each route, and body fields the record doesn't have refused instead of dropped.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-parameters-instead-of-a-record](misuse-parameters-instead-of-a-record.kav) | misuse | negative | `read_item(item_id, q, ctx)`: a handler takes one input record and the context |
| [recipes-braces-in-the-path-are-refused](recipes-braces-in-the-path-are-refused.kav) | recipes | positive | `/items/{item_id}`, `<int:item_id>` and `[item_id]` are refused when the app starts; write `/items/:item_id` |
| [recipes-depends-current-user-is-ctx-user](recipes-depends-current-user-is-ctx-user.kav) | recipes | positive | `Depends(get_current_user)` becomes the app's `auth` and `ctx.user`; no token is 401 |
| [recipes-extra-fields-are-refused](recipes-extra-fields-are-refused.kav) | recipes | failure | Pydantic drops `is_admin`; Rath refuses it with 422 naming the field |
| [usage: gin/recipes-binding-tags-are-invariants](../gin/recipes-binding-tags-are-invariants.kav) | recipes | usage | `Field(ge=1, le=100)`: the record's invariants are the validation |
| [usage: axum/recipes-extractors-are-one-record](../axum/recipes-extractors-are-one-record.kav) | recipes | usage | Path, query and body parameters together in one record |
| [usage: nestjs/recipes-injected-service-is-app-state](../nestjs/recipes-injected-service-is-app-state.kav) | recipes | usage | `Depends(get_db)` for a service: the service is in the app's state |
| [usage: axum/misuse-fail-with-a-status-code](../axum/misuse-fail-with-a-status-code.kav) | misuse | usage | `HTTPException(status_code=404)` as a number: `fail ApiError.NotFound` |
