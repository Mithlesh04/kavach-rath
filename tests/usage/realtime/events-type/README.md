# realtime.Events

`Events<O>`: a stream of server-sent events of `O`s. Its one field is private, so a program never makes one: [`realtime.events`](../events/README.md) hands one to the feed. Its method is [`send`](../events-send/README.md) ([package README](../../../../packages/realtime/README.md)). The folder is `events-type`, since the function `realtime.events` has the folder `events` ([format](../../format.md#where-a-case-goes)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-feed-parameter](basic-a-feed-parameter.kav) | basic | positive | a feed takes an `Events<Order>` |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 3 rows | imported, qualified, a lambda's worked-out type |
| n/a | edges | | a type with no values of its own: what it sends is in [events-send](../events-send/README.md) |
| [misuse-made-by-hand](misuse-made-by-hand.kav) | misuse | negative | its field is private |
| n/a | attack | | it reads nothing from a client |
