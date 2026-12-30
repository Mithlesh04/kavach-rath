# 05-shop

A small but complete service, laid out the way [guide chapter 6](../../docs/guide/06-project-layout.md) recommends: one folder per feature, each with its types, handlers, store and tests.

- **Accounts:** sign-up with Argon2id password hashes (passwords are length-checked, NIST SP 800-63B); sign-in with a sealed session cookie; the same answer for a wrong email and a wrong password, and the same time spent, so accounts can't be discovered.
- **Orders:** owners see and cancel only their own; another user's order looks missing.
- **Admins** (by email, from settings) see every order through a route with `roles: ["admin"]`.
- **Settings** from the environment, every problem reported at once; the session key is a secret.
- **A storefront:** the pages, styles and images in `public/` are served at `/` and `/assets/` (`files`): streamed, with `etag` and 304, never a hidden file or one outside the folder.
- **Photo uploads** (`POST /photos`, signed in): one image of up to 2 MB, its kind checked by its first bytes, saved under a random name in `UPLOAD_DIR` (`uploads`).
- **Compressed answers** (`app.compress()`): JSON and pages of 1 KB or more go out in brotli, zstd or gzip, as the browser asks; the streamed files as they are.
- **Cookie sign-in is protected from cross-site requests** (decision 0007), and CORS answers only the origins in `CORS_ORIGINS`.

```
cp .env.example .env               # then put a real key in it:
NEW_KEY=1 kavach run src/main.kav  # prints SESSION_KEY=…
kavach run --native src/main.kav
```

Open `http://127.0.0.1:8096/docs`, sign up, sign in, and try the orders.

| Path | What |
|---|---|
| [src/main.kav](src/main.kav) | Settings, the app state, every route |
| [src/settings.kav](src/settings.kav) | Typed settings (`config`) |
| [src/app.kav](src/app.kav) | The state every handler reaches as `ctx.state` |
| [src/users/](src/users/) | Accounts: `types.kav`, `store.kav`, `handlers.kav`, `handlers.test.kav` |
| [src/orders/](src/orders/) | Orders: `types.kav`, `store.kav`, `handlers.kav`, `handlers.test.kav` |
| [public/](public/) | The storefront's page and styles |
| [.env.example](.env.example) | The settings, with no secrets |

The stores keep data in memory; [guide chapter 9](../../docs/guide/09-settings-and-data.md) shows the same store on PostgreSQL with a pool.
