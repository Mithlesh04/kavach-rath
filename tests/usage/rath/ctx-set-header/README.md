# rath.Ctx.set_header

`ctx.set_header(name: String, value: String)` adds a header to the answer of the request the handler is answering: `set-cookie`, `location`, caching. It gives no value. Rath adds its safety headers only where the answer has none of that name, so a header the handler sets is kept. `cache-control: no-store, no-transform` keeps an answer uncompressed. Documented in the [rath README](../../../../packages/rath/README.md), [guide 2](../../../../docs/guide/02-handlers-and-input.md#compressed-answers) and [guide 5](../../../../docs/guide/05-security.md#sessions-in-a-cookie).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-location](basic-location.kav) | basic | positive | A `location` header on a 201 |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 5 rows | Values written out, from a template, a call, an expression; a cookie |
| [edges-kept-on-an-error](edges-kept-on-an-error.kav) | edges | positive | set twice, sent twice; kept on an error |
| n/a | nest, chain | | It gives no value |
| [edges-own-security-header-wins](edges-own-security-header-wins.kav) | edges | positive | The handler's `x-frame-options` kept; the other safety headers still added |
| [edges-no-transform-keeps-it-uncompressed](edges-no-transform-keeps-it-uncompressed.kav) | edges | positive | `no-transform` keeps a long answer uncompressed |
| [recipes-sign-out](recipes-sign-out.kav) | recipes | positive | A sign-out handler sends the cookie that ends the session |
| [misuse-number-value](misuse-number-value.kav) | misuse | negative | A number for the value |
| [misuse-result-used](misuse-result-used.kav) | misuse | negative | Its result kept in a const |
| n/a | fails | | It can't fail |
| n/a | attack | | It enforces nothing; see [Open questions](../README.md#open-questions) on header values with line breaks |
