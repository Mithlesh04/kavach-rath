---
title: "config"
nav_order: 4
parent: API
---

{% raw %}
# config

Typed settings from the environment, read once at start. Every problem is collected, so a bad deploy says everything that is wrong in one message. Needs `Env` for `from_env()`; grant it with `can = ["Env"]`.

```kavach
use config

type Settings {
    port: Int
    origins: [String]
    timeout: Duration
    secret database_url: String
}

fn load() -> Settings ! ConfigError uses Env {
    const c = config.from_env()
    const s = Settings(
        port: c.int("PORT", default: 8080, min: 1, max: 65_535),
        origins: c.list("CORS_ORIGINS", default: []),
        timeout: c.duration("TIMEOUT", default: 30.seconds),
        database_url: c.secret_text("DATABASE_URL"),
    )
    try c.done()          // fails with every problem at once
    s
}
```

```
settings are not right:
  PORT must be a whole number, not "80a"
  TIMEOUT must be a time such as 250ms, 30s, 5m or 2h, not "soon"
  DATABASE_URL is not set
```

A wrong value is shown quoted, cut to 40 characters, with a line break written as `\n`: a setting can't add a line to the log.

A `text` setting set but empty is `""`, with no problem: check it yourself if empty is wrong. A secret set but empty is a problem, as an empty key or password is never right. `done` reports every problem noted so far each time it is called, so call it once, after the last getter.

| Getter | Reads |
|---|---|
| `text(name, default:)` | Text |
| `int(name, default:, min:, max:)` | A whole number in a range; `_` may group digits |
| `bool(name, default:)` | `true`/`false`, `1`/`0`, `yes`/`no`, `on`/`off` |
| `list(name, default:)` | Comma-separated items, trimmed |
| `choice(name, choices, default:)` | One of a list, any case |
| `duration(name, default:)` | `250ms`, `30s`, `5m`, `2h`; never below zero |
| `secret_text(name)` | A secret: read with Kavach's `env`, never revealed, never in a problem's text; set but empty is a problem too |

Names are written out, never derived from field names, so a search for `DATABASE_URL` finds where it is read. Non-secret values are revealed in one place (`env_text`), which `kavach audit` lists. `from_map(values)` gives a reader of fixed values for tests.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/config/src/lib.kav) | `Reader`, `from_env`, `from_map`, `ConfigError`, `describe` |
| [src/parse.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/config/src/parse.kav) | Turning text into values, with every rule as an example |
| [src/lib.test.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/config/src/lib.test.kav) | Reading a whole settings record |

{% endraw %}
