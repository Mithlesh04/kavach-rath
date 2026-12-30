# habits/spring

What people used to Spring Boot write in Rath, and Rath's way. Spring spreads an endpoint over annotations: `@GetMapping`, `@PathVariable`, `@RequestBody`, `@PreAuthorize`, `@ResponseStatus` on exception classes, `@Autowired` services. Rath lists every route in one place with its roles, fills one input record from the path and the body, and an error type says its statuses by implementing `Status`.

| Case | Category | Check | About |
|---|---|---|---|
| [misuse-exception-without-status](misuse-exception-without-status.kav) | misuse | negative | An error type without `Status`, as an exception with `@ResponseStatus` would be: refused where the route is added |
| [recipes-preauthorize-is-route-roles](recipes-preauthorize-is-route-roles.kav) | recipes | failure | `@PreAuthorize("hasRole('ADMIN')")` becomes `roles: ["admin"]`; a user without it gets 403 |
| [recipes-path-variable-and-body-must-agree](recipes-path-variable-and-body-must-agree.kav) | recipes | failure | A body `id` that differs from the path's is refused with 422 |
| [usage: nestjs/recipes-injected-service-is-app-state](../nestjs/recipes-injected-service-is-app-state.kav) | recipes | usage | `@Autowired` services: fields of the app's state |
| [usage: gin/recipes-binding-tags-are-invariants](../gin/recipes-binding-tags-are-invariants.kav) | recipes | usage | `@Valid` with `@Min` and `@Max`: the record's invariants |
| [usage: aspnet/recipes-problem-details-by-default](../aspnet/recipes-problem-details-by-default.kav) | recipes | usage | Spring's `ProblemDetail`: every Rath error is problem details already |
| [usage: nestjs/recipes-enable-cors-star-with-credentials](../nestjs/recipes-enable-cors-star-with-credentials.kav) | recipes | usage | `@CrossOrigin(origins = "*", allowCredentials = "true")`: refused at start |
