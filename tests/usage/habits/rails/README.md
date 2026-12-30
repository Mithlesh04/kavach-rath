# habits/rails

What people used to Rails write in Rath, and Rath's way. A Rails controller signs in with `before_action`, reads `current_user`, filters `params` with `require` and `permit`, and needs `protect_from_forgery` for forms. In Rath sign-in is the default, the user is `ctx.user`, the input record is the list of permitted fields, and cookie sign-in refuses changes from other sites by itself.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-current-user](misuse-current-user.kav) | misuse | negative | `current_user`: `ctx.user` |
| [recipes-params-require-root-key](recipes-params-require-root-key.kav) | recipes | failure | `{"order": {…}}` for `params.require(:order)` is 422; send the fields flat |
| [recipes-protect-from-forgery-is-built-in](recipes-protect-from-forgery-is-built-in.kav) | recipes | failure | Cookie sign-in refuses a change from another site with 403, with no token |
| [usage: express/recipes-routes-need-sign-in](../express/recipes-routes-need-sign-in.kav) | recipes | usage | `before_action :authenticate_user!` is the default |
| [usage: fastapi/recipes-extra-fields-are-refused](../fastapi/recipes-extra-fields-are-refused.kav) | recipes | usage | `permit` drops what isn't listed; Rath refuses it |
| [usage: flask/misuse-return-a-status-tuple](../flask/misuse-return-a-status-tuple.kav) | misuse | usage | `render json: order, status: :created`: `status: 201` on the route |
| [usage: spring/misuse-exception-without-status](../spring/misuse-exception-without-status.kav) | misuse | usage | `rescue_from RecordNotFound`: an error type that implements `Status` |
| [usage: django/recipes-debug-is-dev-errors](../django/recipes-debug-is-dev-errors.kav) | recipes | usage | The development error page: `dev_errors(on)` from a setting |
