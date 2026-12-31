# auth.webhook.verify

`webhook.verify(r: Request, secret key: Bytes, now: Int) -> String ! WebhookError` checks a request in the Standard Webhooks format and gives its message id ([decision 0018](../../../../docs/decisions/0018-webhooks-both-ways.md)). The timestamp must be within five minutes of `now` (seconds); signatures are compared in constant time.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-sample](basic-sample.kav) | basic | positive | The format's published sample is accepted |
| [attack-replay.cases.toml](attack-replay.cases.toml) | attack | both, 5 rows | Within five minutes accepted; later or earlier, `OutOfWindow` |
| n/a | places | | pure; no capability |
