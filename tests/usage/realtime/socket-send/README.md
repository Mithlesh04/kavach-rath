# realtime.Socket.send

`Socket<I, O>.send(message: O) ! NetError uses Net`: sends `message` as JSON text. A record is a JSON object; a union's variant with fields is `{"Echo":{"text":"hi"}}` and one without is `"Bye"`, as Kavach writes unions ([package README](../../../../packages/realtime/README.md), [src/room.test.kav](../../../../packages/realtime/src/room.test.kav)). Every case but the misuse ones serves a socket on `127.0.0.1:0`, so it says `Needs: net`.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-greeting](basic-a-greeting.kav) | basic | positive | a record sent on connect |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | a variant with a field, one without, a variable |
| n/a | nest, chain | | it gives no value |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 3 rows | empty text, a quote, a backslash, escaped as JSON |
| [misuse-wrong-message-type](misuse-wrong-message-type.kav) | misuse | negative | an `I` where an `O` goes |
| [misuse-error-not-handled](misuse-error-not-handled.kav) | misuse | negative | its error must be handled |
| n/a | fails | | a network failure can't be made without breaking a connection from outside the program |
| n/a | attack | | it writes the program's own values |
