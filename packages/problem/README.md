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
| `title_of(status)` | The standard name of a status |

A `Problem`'s status is always 400–599 (an invariant).

| File | What |
|---|---|
| [src/lib.kav](src/lib.kav) | The package |
