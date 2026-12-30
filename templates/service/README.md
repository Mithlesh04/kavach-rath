# service

A Rath service, started from Rath's template ([decision 0010](../../docs/decisions/0010-a-starter-template.md)). It is laid out by feature (Rath's guide, chapter 6): one folder per feature, each with its types, store, handlers and tests.

```
cp .env.example .env          # fill in AUTH_ISSUER and AUTH_PUBLIC_KEY
kavach test                   # handler stories and generated tests
kavach run --native src/main.kav
```

Then open `http://127.0.0.1:8080/docs`. Every route needs a bearer token from your identity service (`AUTH_ISSUER`), except `/health` and the docs.

| Path | What |
|---|---|
| `src/main.kav` | Settings, sign-in, every route |
| `src/main.test.kav` | The whole service through Rath's security audit |
| `src/settings.kav` | Typed settings from the environment |
| `src/state.kav` | What handlers reach as `ctx.state` |
| `src/items/` | A feature: `types.kav`, `store.kav`, `handlers.kav`, `handlers.test.kav`. Rename or copy it for yours |
| `.env.example` | The settings, with no secrets |

`src/main.test.kav` runs Rath's security audit on the whole service. Set `DOCS_PUBLIC=false` (the default) in production, so the docs need sign-in.

Next steps: keep data in PostgreSQL (`kavach-postgres`, Rath's guide chapter 9); before the first deploy, go through chapter 11, Running in production.
