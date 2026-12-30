# realtime.Events.send

`Events<O>.send(value: O, id: String = "") ! NetError uses Net`: sends `value` as one server-sent event. A union's variant name is the event's name and its fields are the data (`Placed` with `{"id":7}`); a variant with no fields has `null` data; anything else is a `message` event with the value's JSON. `id`, when given, is the event's id ([package README](../../../../packages/realtime/README.md), [src/lib.kav](../../../../packages/realtime/src/lib.kav)).

Every case that runs serves the stream on `127.0.0.1:0` and reads it whole with `http.get` once the feed ends, so it says `Needs: net`. The cases print each event as its name and data, so they don't depend on the order of the lines inside one event, which Kavach's spec doesn't fix.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-variants-name-their-events](basic-variants-name-their-events.kav) | basic | positive | variant names, fields as data, `null` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | with an id, a variable, three in order |
| n/a | nest, chain | | it gives no value |
| [edges-a-record-is-a-message](edges-a-record-is-a-message.kav) | edges | positive | a record is a `message` event |
| [misuse-wrong-event-type](misuse-wrong-event-type.kav) | misuse | negative | another type than the stream's |
| [misuse-error-not-handled](misuse-error-not-handled.kav) | misuse | negative | its error must be handled |
| n/a | fails | | a client gone midway can't be made without breaking a connection from outside the program |
| n/a | attack | | it sends the program's own values |
