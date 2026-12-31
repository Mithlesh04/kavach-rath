# habits/django

What people used to Django (and Django REST framework) write in Rath, and Rath's way. Django's URL patterns end in a slash and `APPEND_SLASH` redirects the rest; a view decorated `@login_required` is signed in, the others are open; `DEBUG = True` shows errors to every caller. Rath has no trailing slashes, needs sign-in unless a route says `access: Access.Public`, and shows a server error's details only while a setting turns `dev_errors` on.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-user-is-authenticated](misuse-user-is-authenticated.kav) | misuse | negative | `request.user.is_authenticated`: `ctx.user.signed_in()` |
| [recipes-trailing-slash-route](recipes-trailing-slash-route.kav) | recipes | failure | A pattern `/products/` is refused when the app starts |
| [recipes-append-slash-is-refused](recipes-append-slash-is-refused.kav) | recipes | failure | A request for `/products/` is 400, not redirected |
| [recipes-debug-is-dev-errors](recipes-debug-is-dev-errors.kav) | recipes | positive | `DEBUG = True` becomes `dev_errors(on)` from a setting, and `audit()` reports it |
| [usage: express/recipes-routes-need-sign-in](../express/recipes-routes-need-sign-in.kav) | recipes | usage | `@login_required` is the default: an app with signed-in routes and no `auth` won't start |
| [usage: nestjs/recipes-public-decorator-is-public-true](../nestjs/recipes-public-decorator-is-public-true.kav) | recipes | usage | A view open to all says `access: Access.Public` |
| [usage: spring/recipes-preauthorize-is-route-roles](../spring/recipes-preauthorize-is-route-roles.kav) | recipes | usage | `@permission_required`: `roles: [...]` on the route |
| [usage: rails/recipes-protect-from-forgery-is-built-in](../rails/recipes-protect-from-forgery-is-built-in.kav) | recipes | usage | `{% csrf_token %}`: cookie sign-in refuses changes from other sites without a token |
