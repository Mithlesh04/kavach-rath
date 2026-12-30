# tests/usage/fixtures/

Code that many usage cases need, written once: a case asks for one with `Fixture: <name>`, and the runner copies it into the case's project as `src/<name>.kav` ([format](../format.md#the-project-a-case-runs-in)). A fixture is plain Kavach with no headers, and never a case itself.

| Fixture | Used by | What it is |
|---|---|---|
| [rath_provider](rath_provider.kav) | `rath/sso-*`, `rath/signon-*` | A fake OpenID Connect provider on a local port: discovery (`answer`, with the issuer and endpoints to name), a key set (`new_key`, `jwks_of`), and a token endpoint (`token`, `full`) for the client `shop` with the code `c-1` |
| [auth_rsa_provider](auth_rsa_provider.kav) | `auth/jwt-verify`, `auth/jwk-read-set` | An RSA provider's key set (r1 RS256, p1 PS256, s1 too small) and a token each key signed with Python's cryptography package |
| [auth_forge](auth_forge.kav) | `auth/jwt-verify` | `hs256_token(shared, header, body)`: a token signed by hand, with any header and claims |
| [auth_ec_provider](auth_ec_provider.kav) | `auth/oidc-check-id-token` | `jwks_of(key)`: an ES256 provider's key set |
| [client_routes](client_routes.kav) | `client/call` | `Ask`, `Seen`, `Never` and `seen_at(pattern)`: a GET route for the cases about how a call fails |
| [doctor_machines](doctor_machines.kav) | `doctor/*` | `untuned()` and `tuned()`: the `Facts` of two made-up Linux servers, so no case reads its own machine |
| [realtime_events](realtime_events.kav) | `realtime/events-send`, `realtime/room-follow` | `show_events(stream)`: prints a server-sent event stream one event a line |
| [uploads_form](uploads_form.kav) | `uploads/save` | `FormItem` and `form_request(items)`: a `multipart/form-data` POST, each part with an optional file name and content type |
