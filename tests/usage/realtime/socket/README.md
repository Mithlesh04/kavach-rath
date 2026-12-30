# realtime.socket

`socket<I, O>(r: Request, session: fn(Socket<I, O>) ! NetError, trusted: [String] = []) -> Response`: accepts a WebSocket for `session` after checking the browser's origin against the request's `host` and `trusted`. 403 for a refused origin; 400 for a request that isn't a WebSocket; otherwise Kavach's `101 Switching Protocols`, and the session runs on the connection. It enforces the rule against cross-site WebSocket hijacking: a browser sends cookies with an upgrade from any site, and CORS doesn't apply ([package README](../../../../packages/realtime/README.md), [Kavach 14.11](https://github.com/Mithlesh04/kavach/blob/main/docs/spec/14-standard-library/11-http.md)).

None of these cases needs the network: `socket` answers a `Request` value, and only a served connection runs the session. The session's own calls are in [socket-next](../socket-next/README.md), [socket-send](../socket-send/README.md) and [socket-close](../socket-close/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-an-upgrade-from-the-same-site](basic-an-upgrade-from-the-same-site.kav) | basic | positive | 101 for the server's own site |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | `trusted` left out, listed, in a variable |
| n/a | nest, chain | | it gives a `Response`, read in place (`.status`) in every case |
| [places-a-rath-raw-route](places-a-rath-raw-route.kav) | places | positive | inside `app.raw`, answered through `handle` |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | no origin; a plain GET is 400 |
| [misuse-trusted-as-text](misuse-trusted-as-text.kav) | misuse | negative | one origin is still a list |
| [misuse-session-for-other-messages](misuse-session-for-other-messages.kav) | misuse | negative | the session's message types must match |
| n/a | fails | | it never fails: a refusal is an answer |
| [attack.matrix.toml](attack.matrix.toml) | attack | positive, matrix (pairwise) | upgrade or plain × trusted list × hostile origins: 403 |
| [attack-null-origin-with-a-star](attack-null-origin-with-a-star.kav) | attack | positive | `null` with `*` trusted |
