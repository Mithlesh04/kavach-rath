# realtime.Socket.next

`Socket<I, O>.next() -> I? ! SocketError uses Net`: the next message the client sent, decoded into `I`, or `none` once the client closed. A message that isn't JSON text of an `I` is `BadMessage`, a binary one `NotText`, and a network failure `Network` ([package README](../../../../packages/realtime/README.md)). Every case serves a socket on `127.0.0.1:0` and connects to it, so each says `Needs: net` and runs only in a throwaway container.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-said-text-comes-back](basic-said-text-comes-back.kav) | basic | positive | a `Say` read and answered |
| n/a | inputs | | it takes no arguments; the messages it reads are the `edges` rows |
| n/a | nest, chain | | every case reads it inside `catch` and `??`, as the README's chat does |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | a variant without fields, empty text, a wrong variant, not JSON, a wrong type, binary |
| [edges-client-closed-gives-none](edges-client-closed-gives-none.kav) | edges | positive | `none` once the client closed |
| [misuse-error-not-handled](misuse-error-not-handled.kav) | misuse | negative | its error must be handled |
| [misuse-pub-fn-without-net](misuse-pub-fn-without-net.kav) | misuse | negative | a `pub fn` must list `Net` |
| n/a | fails | | a network failure (`Network`) can't be made without breaking a connection from outside the program |
| n/a | places | | it is called in a session, the only place a `Socket` exists |
| n/a | attack | | hostile messages are the refused rows of `edges`; Kavach closes a socket whose message is too large |
