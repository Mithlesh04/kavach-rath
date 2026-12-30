# realtime.decode

`decode<I>(m: WsMessage) -> I ! SocketError`: a WebSocket message as an `I`. Text is JSON decoded into `I` (`BadMessage` when it isn't one, every problem listed); a binary message is `NotText`. A union `I` is written as Kavach writes unions in JSON: `{"Say":{"text":"hi"}}` for a variant with fields, `"Leave"` for one without ([src/lib.kav](../../../../packages/realtime/src/lib.kav), [src/lib.test.kav](../../../../packages/realtime/src/lib.test.kav)). It needs no network.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-said-text](basic-said-text.kav) | basic | positive | a `Say` message |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | a literal, a variable, text made by `json` |
| [nest-inside-a-match](nest-inside-a-match.kav) | nest | positive | decoded inside the `match` that answers it |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 5 rows | a variant without fields, empty text, a record, a string, a number |
| [misuse-text-for-a-message](misuse-text-for-a-message.kav) | misuse | negative | text where a `WsMessage` goes |
| [misuse-error-not-handled](misuse-error-not-handled.kav) | misuse | negative | its error must be handled |
| [fails.cases.toml](fails.cases.toml) | fails | failure, 7 rows | unknown variants, not JSON, empty, wrong types: `BadMessage` |
| [fails-binary-message](fails-binary-message.kav) | fails | failure | binary is `NotText` |
| n/a | attack | | hostile messages are refused as `fails` shows; it guards no security rule of its own |
