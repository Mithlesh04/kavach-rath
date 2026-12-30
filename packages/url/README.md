# url

Percent-encoding (RFC 3986) and query strings, as browsers send them. Pure: no capabilities.

| Function | Gives |
|---|---|
| `url.decode(text, plus: false) -> String ! UrlError` | `%XX` turned back into bytes; with `plus`, `+` becomes a space. A bad escape, bytes that aren't UTF-8, or a byte 0 is an error |
| `url.encode(text) -> String` | Every byte but `A–Z a–z 0–9 - . _ ~` written as `%XX` |
| `url.query(text) -> [Pair] ! UrlError` | The `name=value` pairs of a query string, decoded, in order |

```kavach
use url

const pairs = try url.query("q=caf%C3%A9&page=2")
print(pairs[0].value)              // café
print(url.encode("a/b c"))         // a%2Fb%20c
```

`decode(encode(text)) == text` for every text without a byte 0: a contract on `encode` that `kavach test` checks with generated text.

| File | What |
|---|---|
| [src/lib.kav](src/lib.kav) | The package |
