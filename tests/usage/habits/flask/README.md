# habits/flask

What people used to Flask write in Rath, and Rath's way. A Flask view reads `request.form` or `request.json`, converts path pieces with `<int:id>`, and returns `(body, status)`. A Rath handler gets one typed input record from a JSON body, the query and the path, converted by the fields' types, and returns its result; the route says its status.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-return-a-status-tuple](misuse-return-a-status-tuple.kav) | misuse | negative | `return note, 201`: return the result, and say `status: 201` on the route |
| [recipes-int-converter-is-the-field-type](recipes-int-converter-is-the-field-type.kav) | recipes | positive | `<int:id>` becomes `:id` with an `Int` field; text is 422, not 404 |
| [recipes-request-form-is-refused](recipes-request-form-is-refused.kav) | recipes | failure | A form body on a typed route is 415; send JSON |
| [usage: fastapi/recipes-braces-in-the-path-are-refused](../fastapi/recipes-braces-in-the-path-are-refused.kav) | recipes | usage | A pattern piece in another framework's syntax is refused when the app starts: `<int:id>` as `{item_id}` is |
| [usage: express/misuse-module-array-as-store](../express/misuse-module-array-as-store.kav) | misuse | usage | A module-level list or `g` as a store: the app's state |
| [usage: gin/recipes-cors-default-is-off](../gin/recipes-cors-default-is-off.kav) | recipes | usage | `CORS(app)` from Flask-CORS allows every origin; Rath's CORS is off until a policy |
| [usage: django/recipes-debug-is-dev-errors](../django/recipes-debug-is-dev-errors.kav) | recipes | usage | `app.run(debug=True)`: `dev_errors(on)` from a setting |
