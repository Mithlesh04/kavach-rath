# client.call

`client.call<P, R, E>(target: Target, route: Route<P, R, E>, input: P, request_id: String = "", retry: Retry = Retry(), idempotency_key: String = "", breaker: Breaker? = none, deadline_ms: Int? = none, budget: Budget? = none, links: Links? = none) -> R ! CallError<E> uses Net, Clock, Random`: calls `route` of the service at `target` with `input`. HTTP/2 over TLS by default; the request id and the trace context go along; the token is sent only to its service. Retries only what is safe (`retryable`), through `breaker` (`Open` while it is open), within `deadline_ms` (`TimedOut` when it is spent, sent as `x-timeout-ms`), and while `budget` lasts. Documented in [the client README](../../../../packages/client/README.md), [guide 7](../../../../docs/guide/07-services.md) and [design/services.md](../../../../docs/design/services.md). Cases that need a listening socket say `Needs: net`; the others fail before anything is sent.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-local-service](basic-a-local-service.kav) | basic | positive | a typed call to a local service (`Needs: net`) |
| n/a | forms | | one function form; its named arguments are in the other cases |
| n/a | layout | | made by the tool from other cases |
| [inputs-without-a-network.cases.toml](inputs-without-a-network.cases.toml) | inputs | failure, 3 rows | no time left, an open breaker, an input missing its path piece |
| n/a | types | | generic over the route's types, covered by every case |
| n/a | nest | | covered by chain |
| [chain-the-error-as-a-value](chain-the-error-as-a-value.kav) | chain | positive | `catch` into a value, then a field |
| [places-a-handler](places-a-handler.kav) | places | positive | in a Rath handler |
| [places-a-task](places-a-task.kav) | places | positive | in spawned tasks |
| [places-a-test](places-a-test.kav) | places | positive | in a `test` with `uses` |
| [places-main](places-main.kav) | places | failure | in `main` |
| [mix-retries-only-what-is-safe](mix-retries-only-what-is-safe.kav) | mix | positive | `Retry` and `idempotency_key` against a 503 (`Needs: net`) |
| [mix-a-breaker-through-an-outage](mix-a-breaker-through-an-outage.kav) | mix | failure | a breaker opening (`Needs: net`) |
| [edges-a-deadline-already-past](edges-a-deadline-already-past.kav) | edges | failure | a negative deadline |
| [edges-the-deadline-before-the-breaker](edges-the-deadline-before-the-breaker.kav) | edges | positive | no time left and an open breaker: `TimedOut` |
| [misuse-the-wrong-input](misuse-the-wrong-input.kav) | misuse | negative | another type for the route's input |
| [misuse-without-try](misuse-without-try.kav) | misuse | negative | the error left unhandled |
| [fails-no-service-there](fails-no-service-there.kav) | fails | failure | `Network` (`Needs: net`) |
| n/a | attack | | the call's safety rules are mix cases; a hostile answer is `answer`'s attack |
| n/a | recipes | | `examples/03-services` and `examples/08-orders-mesh` are the recipes |
| n/a | stages | | no `require` |
