# client

Usage cases for the [client package](../../../packages/client/README.md): calling another service through its contract (`client.call`, `build`, `answer`), internal tokens, retries (`Retry`, `retryable`, `backoff_cap`), the circuit breaker (`client.breaker`), the retry budget (`client.budget`) and kept connections (`client.links`). Most cases never touch the network: a call fails before anything is sent when its deadline is spent, its breaker is open or its input can't be sent, and `build` and `answer` are pure. The cases that need a listening socket say `Needs: net` and run only in a throwaway container; they listen on `127.0.0.1` and call nothing outside. No case prints a token. The calls about how a call fails share the route in [fixtures/client_routes.kav](../fixtures/client_routes.kav).

Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [internal-issuer](internal-issuer/README.md) | constant | 4 | `client.internal_issuer` |
| [internal-token](internal-token/README.md) | function | 18 | `client.internal_token`: 60 seconds, one service |
| [target](target/README.md) | type | 8 | `client.Target`: address, TLS, secret token and key |
| [call-error](call-error/README.md) | union | 4 | `client.CallError<E>` |
| [retry](retry/README.md) | type | 14 | `client.Retry` and its invariants |
| [retryable](retryable/README.md) | function | 7 | `client.retryable`: only what is safe to repeat |
| [backoff-cap](backoff-cap/README.md) | function | 14 | `client.backoff_cap` |
| [built](built/README.md) | type | 4 | `client.Built` |
| [build](build/README.md) | function | 15 | `client.build`, and a call through `app.handle` |
| [answer](answer/README.md) | function | 17 | `client.answer<R, E>`: typed results and errors |
| [call](call/README.md) | function | 16 | `client.call`: deadlines, breaker, retries, places |
| [breaker-state](breaker-state/README.md) | type | 4 | `client.breaker.State` |
| [breaker-after](breaker-after/README.md) | function | 13 | `client.breaker.after` |
| [breaker-breaker](breaker-breaker/README.md) | type | 4 | `client.breaker.Breaker` |
| [breaker-breaker-allow](breaker-breaker-allow/README.md) | method | 9 | `Breaker.allow` |
| [breaker-breaker-record](breaker-breaker-record/README.md) | method | 9 | `Breaker.record` |
| [breaker-breaker-is-open](breaker-breaker-is-open/README.md) | method | 6 | `Breaker.is_open` |
| [breaker-new-breaker](breaker-new-breaker/README.md) | function | 16 | `client.breaker.new_breaker` |
| [budget-retry](budget-retry/README.md) | function | 12 | `client.budget.retry` |
| [budget-budget](budget-budget/README.md) | type | 4 | `client.budget.Budget` |
| [budget-budget-take-retry](budget-budget-take-retry/README.md) | method | 8 | `Budget.take_retry` |
| [budget-budget-success](budget-budget-success/README.md) | method | 4 | `Budget.success` |
| [budget-new-budget](budget-new-budget/README.md) | function | 4 | `client.budget.new_budget` |
| [links-links](links-links/README.md) | type | 4 | `client.links.Links` |
| [links-links-find](links-links-find/README.md) | method | 5 | `Links.find` |
| [links-links-keep](links-links-keep/README.md) | method | 5 | `Links.keep` (`Needs: net`) |
| [links-links-size](links-links-size/README.md) | method | 5 | `Links.size` |
| [links-new](links-new/README.md) | function | 4 | `client.links.new` |

## Open questions

Answered 2027-01-01 in the [package README](../../../packages/client/README.md#details), each with a case: an answer that isn't JSON ([answer/edges-not-json](answer/edges-not-json.kav)) and the route's code with data that doesn't fit ([answer/inputs-statuses-and-bodies](answer/inputs-statuses-and-bodies.cases.toml)) are `Refused`, an empty request id sends no header ([build/edges-no-request-id](build/edges-no-request-id.kav)), the deadline comes before the breaker ([call/edges-the-deadline-before-the-breaker](call/edges-the-deadline-before-the-breaker.kav)), a breaker is open during its trial ([breaker-breaker-is-open/edges-open-during-the-trial](breaker-breaker-is-open/edges-open-during-the-trial.kav)), methods are capitals ([retryable/edges-methods-in-capitals](retryable/edges-methods-in-capitals.kav)), and `Links` owns its connections. The error codes the cases use, `private`, `no-value` and `arguments`, are the ones Kavach 13.6 names for those mistakes. None are left.
