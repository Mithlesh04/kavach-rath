# realtime.events

`events<O>(r: Request, feed: fn(Events<O>) ! NetError) -> Response`: starts a server-sent event stream for `feed`. Kavach's `http.events` answers `200` with `text/event-stream`, then runs `feed` on the connection ([package README](../../../../packages/realtime/README.md), [Kavach 14.11](https://github.com/Mithlesh04/kavach/blob/main/docs/spec/14-standard-library/11-http.md)). These cases need no network: only a served connection runs the feed, whose sends are [Events.send](../events-send/README.md)'s cases.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-feed-starts](basic-a-feed-starts.kav) | basic | positive | 200 and `text/event-stream` |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 3 rows | a named feed, a lambda, a feed given a value |
| n/a | nest, chain | | it gives a `Response`, read in place (`.status`) |
| [places-a-rath-raw-route](places-a-rath-raw-route.kav) | places | positive | inside `app.raw`, answered through `handle` |
| n/a | edges | | the head is the same for every request; over HTTP/2 a stream gets 501, which needs a served HTTP/2 connection |
| [misuse-feed-of-other-events](misuse-feed-of-other-events.kav) | misuse | negative | the feed's event type must match |
| n/a | fails | | it never fails |
| n/a | attack | | it reads nothing from the request |
