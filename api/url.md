---
title: "url"
nav_order: 17
parent: API
---

{% raw %}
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

## Details

- **`BadEscape(at:)`** counts bytes, not characters: in `é%zz` the `%` is at byte 2. In `query` it counts from the start of the name or value that holds the escape, not from the start of the query string.
- **A piece with several `=`** splits at the first: `a=1=2` gives the value `1=2`.
- **A piece with no name** (`=v`) is kept, with the name `""`.
- **A leading `?`** is not cut off: `query("?a=1")` gives the name `?a`. Pass the text after the `?`.

| File | What |
|---|---|
| [src/lib.kav](https://github.com/Mithlesh04/kavach-rath/blob/main/packages/url/src/lib.kav) | The package |

{% endraw %}
