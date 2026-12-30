# realtime.Socket.close

`Socket<I, O>.close() uses Net`: says goodbye and closes the socket. The client's next `receive` gives `none` ([package README](../../../../packages/realtime/README.md), [Kavach 14.11](https://github.com/Mithlesh04/kavach/blob/main/docs/spec/14-standard-library/11-http.md)). The cases that run serve a socket on `127.0.0.1:0`, so they say `Needs: net`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-greet-then-close](basic-greet-then-close.kav) | basic | positive | a goodbye, then the end |
| n/a | inputs | | it takes no arguments |
| n/a | nest, chain | | it gives no value |
| [edges-close-at-once](edges-close-at-once.kav) | edges | positive | closed before sending anything |
| [misuse-pub-fn-without-net](misuse-pub-fn-without-net.kav) | misuse | negative | a `pub fn` must list `Net` |
| n/a | fails | | it can't fail |
| n/a | attack | | it takes no input |
