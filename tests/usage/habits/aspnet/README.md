# habits/aspnet

What people used to ASP.NET Core write in Rath, and Rath's way. ASP.NET Core adds behaviour with attributes (`[Authorize(Roles = "Admin")]`, `[FromBody]`) and middleware (`UseHsts`, `AddProblemDetails`, `UseCors`). Rath's routes carry their roles, its answers are problem details already, and HSTS is one call.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-is-in-role](misuse-is-in-role.kav) | misuse | negative | `User.IsInRole("Admin")`: `ctx.user.has("admin")` |
| [recipes-use-hsts-is-hsts](recipes-use-hsts-is-hsts.kav) | recipes | positive | `app.UseHsts()` becomes `.hsts()`, two years by default |
| [recipes-problem-details-by-default](recipes-problem-details-by-default.kav) | recipes | failure | Rath's own 404 and 405 are problem details, with no setup |
| [usage: spring/recipes-preauthorize-is-route-roles](../spring/recipes-preauthorize-is-route-roles.kav) | recipes | usage | `[Authorize(Roles = "Admin")]`: `roles: ["admin"]` on the route |
| [usage: fastapi/recipes-braces-in-the-path-are-refused](../fastapi/recipes-braces-in-the-path-are-refused.kav) | recipes | usage | `[HttpGet("{id}")]`: `/:id` |
| [usage: flask/recipes-int-converter-is-the-field-type](../flask/recipes-int-converter-is-the-field-type.kav) | recipes | usage | `{id:int}` route constraints: the field's type, 422 for text |
| [usage: gin/recipes-cors-default-is-off](../gin/recipes-cors-default-is-off.kav) | recipes | usage | `AllowAnyOrigin()`: CORS stays off until a policy names the sites |
