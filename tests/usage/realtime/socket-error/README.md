# realtime.SocketError

`SocketError = Network(error: NetError) | BadMessage(error: JsonError) | NotText`: why a socket's next message can't be read. The network failed; the message isn't JSON text of an `I` (the `JsonError` lists every problem); or the message is binary ([src/lib.kav](../../../../packages/realtime/src/lib.kav)). [`decode`](../decode/README.md) and [`Socket.next`](../socket-next/README.md) give it.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-binary-is-not-text](basic-binary-is-not-text.kav) | basic | positive | a binary message is `NotText` |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 2 rows | `Network` and `NotText` made and matched |
| [forms-bad-message](forms-bad-message.kav) | forms | positive | `BadMessage` from a decode's `JsonError` |
| n/a | edges | | three variants, each made in `forms`; the messages that give each are [decode's edges](../decode/README.md) |
| [misuse-match-misses-not-text](misuse-match-misses-not-text.kav) | misuse | negative | a `match` must cover every variant |
| [misuse-variant-without-its-type](misuse-variant-without-its-type.kav) | misuse | negative | `NotText` alone |
| n/a | attack | | hostile messages are [decode](../decode/README.md)'s and [socket-next](../socket-next/README.md)'s cases |
