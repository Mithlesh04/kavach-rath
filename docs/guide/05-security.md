# 5. Security

Rath is secure by default ([decision 0003](../decisions/0003-secure-by-default.md)). This chapter shows what you write, and what you must still do yourself. The full threat model is in [design/security-model.md](../design/security-model.md).

## Sign-in

Every route needs sign-in unless it says `access: Access.Public`. You give Rath one function that decides who a request is from:

```kavach
fn sign_in(r: Request, state: Store) -> User ! AuthError {
    const token = rath.bearer(r) ?? fail AuthError.Missing   // a secret: it can't be logged
    const session = state.sessions.find(reveal(token)) ?? fail AuthError.Invalid(reason: "unknown token")
    if session.expired() {
        fail AuthError.Expired
    }
    User(id: session.user_id, roles: session.roles)
}

rath.app(store).auth(sign_in)
```

A refused request gets 401 with `www-authenticate: Bearer`; the handler never runs. An app with routes that need sign-in and no `auth` refuses to start.

### Signed tokens in one line

When an identity service issues JWTs, let Rath check them:

```kavach
const keys = [try jwt.ed25519_key("2026-11", signing_secret)]   // or jwt.public_key(…) to only check
rath.app(store).auth_jwt(keys, "https://id.example.com", "orders")
```

The token's `sub` becomes `ctx.user.id` and its `roles` the user's roles. The checks are hardened: the algorithm comes from the key (no `alg: none`, no algorithm confusion), keys are never taken from the token, and expiry, issuer and audience are always checked ([auth package](../../packages/auth/README.md)).

### Sessions in a cookie

For browser apps, sign users in with a sealed cookie. A sign-in handler checks the password and sets the cookie; `auth_session` reads it on every request:

```kavach
fn sign_in(input: Credentials, ctx: Ctx<Store>) -> Done ! ApiError {
    const found = ctx.state.users.find(input.email)
    // A password is checked even for an unknown email, against a hash made
    // once at start, so the time taken doesn't tell which emails have accounts.
    const hash = found?.password_hash ?? ctx.state.unknown_hash
    const right = crypto.check_password(input.password, hash)
    const user = found ?? fail ApiError.Unauthorized
    if not right {
        fail ApiError.Unauthorized
    }
    const cookie = rath.session_cookie(ctx.state.session_key, User(id: user.id, roles: user.roles), 86_400) catch _ => fail ApiError.Unavailable
    ctx.set_header("set-cookie", cookie)
    Done(ok: true)
}

rath.app(store)
    .auth_session(store.session_key)                // a 32-byte key from crypto.aes_key()
    .post("/sign-in", sign_in, access: Access.Public)
```

To end sessions before their cookie expires (a user signs out everywhere, or loses a role), give `auth_session` a check. It gets the user, when the session was made (seconds since 1970) and the app's state, on every request with a cookie; `false` is a 401:

```kavach
.auth_session(store.session_key, still_valid: (user: User, made: Int, store: Store) => made >= store.signed_out_at(user.id))
```

Write the lambda's parameter types, as here: Kavach 1.1.0 otherwise warns that `signed_out_at` is never called, and warnings stop a release build (K53 in [kavach-needs.md](../kavach-needs.md), fixed for Kavach 1.2).

The cookie is `__Host-sid` (another name must also start with `__Host-`, so a sibling subdomain can't plant one), sealed with AES-256-GCM (the browser can neither read nor change it), `HttpOnly; Secure; SameSite=Lax`. **Requests that change something (`POST`, `PUT`, `PATCH`, `DELETE`) from another site are refused** (CSRF), using headers browsers send and pages can't forge ([decision 0007](../decisions/0007-csrf-by-fetch-metadata.md)). An app served over HTTPS (with `tls` or `hsts`) also refuses an `http://` origin on its own host, since a network attacker can serve that page. So a `GET` route must never change data.

API keys: `auth.apikey` makes keys shown once and stored as hashes. Passwords: Kavach's `crypto.hash_password` and `crypto.check_password` (Argon2id).

### Single sign-on

`auth.oidc` and `auth.jwk` do OpenID Connect's code flow with PKCE: the sign-in URL, the state and nonce, the provider's key set, and every check on the ID token ([auth package](../../packages/auth/README.md#single-sign-on-authoidc-authjwk)). RSA keys (RS256, PS256), which most providers sign with, are read too. In an app, single sign-on is one call ([decision 0011](../decisions/0011-single-sign-on-in-the-framework.md)):

```kavach
use rath.sso

const idp = try sso.connect("https://accounts.google.com", time.now_ms())   // at start
app.auth_session(session_key)
   .auth_oidc(idp, "shop", try env("OIDC_SECRET"), "https://shop.example.com/auth/callback", users.from_claims)
```

It adds `GET /auth/sign-in` and the callback route. The sign-in's state, nonce and PKCE verifier stay in a sealed ten-minute cookie; the callback checks them, exchanges the code, checks the ID token with the provider's keys (fetched again, at most once a minute, when the provider rotates them), and calls `users.from_claims(claims, state) -> User ! AuthError`, where you find or create your user. Then the session cookie is set, and the browser goes to `after` (`/`), always a path of your site. The session lasts `seconds` (12 hours by default). A failure is a plain 401; the reason is logged as `SignInFailed`.

Find your user by `claims.iss` and `claims.sub`, never by email. Some providers let people type any email address, so an email can name someone else's account. `claims.email` is set only when the provider says it verified the address (`claims.email_verified`).

### Roles

```kavach
app.delete("/products/:id", products.remove, roles: ["admin"])   // 403 for users without the role
```

A public route can't name roles: the app refuses to start. Inside a handler, `ctx.user.has("admin")` checks a role.

### Pages for everyone that know who is signed in

A route may be for everyone, but show more to someone signed in, such as a product page with "your last order". Give it `access: Access.Optional` ([decision 0012](../decisions/0012-optional-sign-in-on-public-routes.md)):

```kavach
app.get("/products/:id", show_product, access: Access.Optional)

fn show_product(input: ProductRef, ctx: Ctx<Shop>) -> ProductPage ! ApiError {
    const last = if ctx.user.signed_in() { ctx.state.orders.last_of(ctx.user.id, input.id) } else { none }
    …
}
```

| `access:` | Who may call | What the handler sees |
|---|---|---|
| `Access.SignedIn` (the default) | Someone the app's `auth` signs in; others get 401 | The user |
| `Access.Public` | Anyone; the app's `auth` doesn't run | No user (`ctx.user.id` is `""`) |
| `Access.Optional` | Anyone; the app's `auth` runs | The user when one is signed in, else no user |

On an optional route:

- A missing token gives no user. A bad or expired one gives no user too, as a page for everyone should, and is logged as `SignInFailed`.
- A session cookie sent from another site is refused with 403 (CSRF), as on a signed-in route.
- Every answer carries `cache-control: no-store` and `vary: cookie, authorization`, so no shared cache gives one user's page to the next visitor.
- `roles:` and `callers:` are refused when the app starts, as on a public route, and so is an app with no `auth`.

## Ownership: your job, made simple

Rath knows **who** is asking. Only your handler knows whether that user may see **this** object. Check it every time, and answer "not found", not "forbidden", so ids can't be probed:

```kavach
pub fn get(input: OrderRef, ctx: Ctx<Store>) -> Order ! OrderError {
    const order = ctx.state.find(input.id) ?? fail OrderError.NotFound
    if order.owner != ctx.user.id {
        fail OrderError.NotFound
    }
    order
}
```

Use random ids (`crypto.token()`), not counters, so ids can't be guessed. For roles: `if not ctx.user.has("admin") { fail ApiError.Forbidden }`.

## Tenants

An app that serves many customers (companies, shops, teams), each with its own data, names the tenant of each request ([decision 0020](../decisions/0020-tenants.md)):

```kavach
fn check(r: Request, s: Store) -> User ! AuthError {
    const token = reveal(rath.bearer(r) ?? fail AuthError.Missing)
    const found = s.user_of(token) ?? fail AuthError.Invalid(reason: "unknown token")
    User(id: found.id, tenant: found.company)
}

rath.app(store)
    .auth(check)
    .tenants(Tenancy.Subdomain(base: "example.com"), known: (name, s) => s.has_company(name))
    .rate_limit(limit, by: throttle.By.Tenant)
```

| A request… | Answer |
|---|---|
| To `acme.example.com`, from a user of acme | The handler's; `ctx.tenant` is `"acme"` |
| To `globex.example.com`, from a user of acme | 403, before the handler runs |
| For a tenant `known` says doesn't exist, or naming none | 404 |

The tenant comes from the subdomain (`Tenancy.Subdomain(base:)`) or a header (`Tenancy.Header(name:)`). It is 1 to 63 lowercase letters, digits and `-`. With `by: throttle.By.Tenant`, each tenant has its own rate limit, so one busy customer can't slow down the others.

Still filter by tenant in every query: `where tenant = $1` with `ctx.tenant`. Rath stops a user from asking for another tenant. Only your queries keep one tenant's rows from another's answers.

## What you get without writing anything

- Unknown body fields refused, so no mass assignment.
- Path tricks refused (`..`, `%2F`, `\`).
- Size, time and count limits on every client (change them with `.limits(ServeLimits(…))`).
- Security headers on every answer; `cache-control: no-store` when signed in.
- Errors without internals; request ids that can't forge log lines.

## CORS

Off until you turn it on: with no policy, a browser's preflight gets 403 and an ordinary answer carries no CORS headers, so no other site's page can read it. Name the sites whose pages may call your API:

```kavach
app.cors(cors.Policy(origins: ["https://shop.example.com", "https://*.example.com"], credentials: true))
```

- Origins match exactly. `https://*.example.com` matches subdomains, not `example.com` itself, and never `evilexample.com`.
- The origin `null` is never allowed.
- `origins: ["*"]` with `credentials: true` stops the app from starting.
- Preflights are answered from your routes, so the allowed methods are always exact.

## Rate limits

```kavach
use rath.throttle

app.rate_limit(ratelimit.Limit(requests: 100, window_ms: 60_000, burst: 20))           // per signed-in user
app.rate_limit(limit, by: throttle.By.Header(name: "x-api-key"))                          // per API key
app.rate_limit(limit, by: throttle.By.Address(proxies: ["10.0.0.5"]))                     // per client address
```

Past the limit, a request gets 429 with `retry-after`; every answer says what is left (`RateLimit-Policy`, `RateLimit`). Buckets are taken atomically across cores. Per client address, list your load balancer's addresses in `proxies`: `x-forwarded-for` is believed only from them, read from the right, so a client can't choose its own bucket by sending the header. Without proxies listed, the connection's own address counts.

**Attempts are limited without a line.** Every app counts, per client address, requests to public routes that change something (a sign-in, a sign-up) and requests whose sign-in fails. Past 30 a minute, with bursts of 10, they get 429, and a public route's handler doesn't run, so passwords can't be guessed fast and Argon2 checks can't be used to load the server. Public `GET`s, such as health checks, aren't counted. Behind a load balancer, list it, or every client shares its address ([decision 0015](../decisions/0015-production-defaults.md)):

```kavach
app.attempt_limit(ratelimit.Limit(requests: 30, window_ms: 60_000, burst: 10), proxies: ["10.0.0.5"])
```

## HTTPS

Serve over TLS with a certificate and key (PEM), or put the app behind a load balancer that does:

```kavach
app.tls(cert_pem, try env("TLS_KEY"))          // HTTPS here; browsers told to keep to HTTPS (HSTS)
app.tls(cert_pem, key_pem, clients: ca_pem)    // mutual TLS: callers need a certificate from your CA
app.hsts()                                      // behind a TLS-ending load balancer: HSTS only
```

The key is a `secret` parameter, so a key read with `env` goes in as it is: no `reveal`, and it can't reach a log.

## Secrets

Read keys and passwords with Kavach's `env(…)`: the value is a secret that can't be printed, logged or put in an error. Mark a value that isn't secret, like a port, with `reveal`:

```kavach
const db_password = try env("DB_PASSWORD")             // stays secret
const port = try Int(reveal(env("PORT") catch "8080")) // not a secret
```

Never put a secret in a URL, a query string or a log line. Keep `.env` out of git (Rath's `.gitignore` does).

## Dependencies

Grant each dependency only what it needs:

```toml
rath = { git = "https://github.com/Mithlesh04/kavach-rath", tag = "v1.0.0", dir = "packages/rath", can = ["Net"] }
cors = { git = "https://github.com/Mithlesh04/kavach-rath", tag = "v1.0.0", dir = "packages/cors" }   # pure: nothing granted
```

A package that tries to use more doesn't compile.

## A review checklist

Rath checks most things. Reviewers still check:

1. Every `access: Access.Public` is meant to be public.
2. Every handler that reads or changes an object checks its owner.
3. Nothing `reveal`s a secret.
4. Raw routes (files, uploads) check their own sizes and types.
