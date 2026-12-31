# habits/nestjs

What people used to NestJS write in Rath, and Rath's way. NestJS builds an app from modules, controllers and providers joined by a dependency-injection container, with decorators for routes, guards and validation. Rath has none of these: routes are listed in one place, services are fields of the app's state, and every route needs sign-in unless it says `access: Access.Public` ([decision 0002](../../../../docs/decisions/0002-handlers-take-one-record-and-a-context.md), [decision 0003](../../../../docs/decisions/0003-secure-by-default.md)).

| Case | Category | Check | About |
|---|---|---|---|
| [recipes-public-decorator-is-public-true](recipes-public-decorator-is-public-true.kav) | recipes | positive | A global guard and `@Public()` become the app's `auth` and `access: Access.Public` |
| [recipes-injected-service-is-app-state](recipes-injected-service-is-app-state.kav) | recipes | positive | A service injected in the constructor becomes a field of `ctx.state` |
| [recipes-enable-cors-star-with-credentials](recipes-enable-cors-star-with-credentials.kav) | recipes | failure | `enableCors({ origin: '*', credentials: true })`: the app refuses to start |
| n/a | misuse | | NestJS habits that don't compile (decorators, `throw new NotFoundException()`, `async` methods) have no code in Kavach's spec yet: see the group's [Open questions](../README.md#open-questions) |
| [usage: gin/recipes-binding-tags-are-invariants](../gin/recipes-binding-tags-are-invariants.kav) | recipes | usage | `class-validator` decorators on a DTO: the record's invariants |
| [usage: spring/recipes-preauthorize-is-route-roles](../spring/recipes-preauthorize-is-route-roles.kav) | recipes | usage | `@Roles('admin')` with a `RolesGuard`: `roles: ["admin"]` |
| [usage: fastapi/recipes-extra-fields-are-refused](../fastapi/recipes-extra-fields-are-refused.kav) | recipes | usage | `ValidationPipe({ whitelist: true })` strips unknown fields; Rath refuses them |
| [usage: axum/misuse-fail-with-a-status-code](../axum/misuse-fail-with-a-status-code.kav) | misuse | usage | `HttpException` with a status number: `fail` with the error type |
