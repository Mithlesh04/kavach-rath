---
title: "problem"
nav_order: 11
parent: API
---

{% raw %}
# problem

Error answers in one shape: problem details (RFC 9457), sent as `application/problem+json`. Pure: no capabilities.

```kavach
use problem

const p = problem.of_error(409, json.of(OrderError.OutOfStock(item: "pen")))
// {"type":"about:blank","title":"Conflict","status":409,"code":"OutOfStock","data":{"item":"pen"}}
const answer = problem.response(p with { instance: request_id })
```

| Function | Gives |
|---|---|
| `of_status(status, detail: "")` | A problem with only a status: its title, and the title without spaces as its code |
| `of_error(status, error)` | A problem from an error value as JSON: the variant's name as `code`, its fields as `data`. **For 5xx, `data` is dropped**, so a server error never shows hosts, queries or file names |
| `invalid(json_error)` | A 422 listing every problem of a decoding error, each with its path |
| `to_json(p)`, `response(p)` | The problem as JSON, or as an HTTP response. A 5xx is written without its `data`, even one made by hand |
| `title_of(status)` | The standard name of an error status, 400–599 (a `require`); another 4xx is `Client Error`, another 5xx `Server Error` |

A `Problem`'s status is always 400–599 (an invariant).

## Details

- **The order of the members** is `type`, `title`, `status`, `code`, then `detail`, `instance`, `errors` and `data`, each only when set.
- **`of_error` with JSON that isn't a variant's form** (a number, a list, an object with more than one key) gives the status's code, such as `Conflict`, and no data.
- **`invalid` with another `JsonError`** (`Syntax`, `TooDeep`, `TooLarge`, `DuplicateKey`) gives one field error with the path `""` and the error as printed.
- **An invariant's path is `""`**: it belongs to the whole record, as Kavach 2.12 says. A field of the wrong type has its own path.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/problem/src/lib.kav) | The package |

{% endraw %}
