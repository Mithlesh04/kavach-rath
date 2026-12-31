# habits/axum

What people used to Axum write in Rath, and Rath's way. An Axum handler takes extractors (`Path`, `Query`, `Json`, `State`) and returns `Result<Json<T>, StatusCode>`; shared data is `Arc<Mutex<…>>`. A Rath handler takes one input record and the context, fails with a value of its error type, and keeps changing data in a `Shared` field of the app's state. Axum 0.8's `/{id}` paths are written `/:id` ([fastapi/recipes-braces-in-the-path-are-refused](../fastapi/recipes-braces-in-the-path-are-refused.kav)).

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-fail-with-a-status-code](misuse-fail-with-a-status-code.kav) | misuse | negative | `Err(StatusCode::NOT_FOUND)` as `fail 404`: fail with `ApiError.NotFound` |
| [recipes-extractors-are-one-record](recipes-extractors-are-one-record.kav) | recipes | positive | `Path`, `Query` and `Json` become one input record |
| [recipes-arc-mutex-state-is-shared](recipes-arc-mutex-state-is-shared.kav) | recipes | positive | `State<Arc<Mutex<u64>>>` becomes a `Shared` field of the app's state |
| [usage: spring/misuse-exception-without-status](../spring/misuse-exception-without-status.kav) | misuse | usage | `impl IntoResponse for MyError`: `extend MyError: Status` |
| [usage: express/recipes-error-handler-hides-the-stack](../express/recipes-error-handler-hides-the-stack.kav) | recipes | usage | A 500 never carries the error's text |
