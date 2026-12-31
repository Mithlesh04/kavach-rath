# rath.App.webhook

`app.webhook(pattern, check: fn(Request) -> String ! WebhookError, handler: fn(Request, String, Ctx<S>) -> Response) -> App<S>` is a public `POST` route whose `check` proves the sender ([decision 0018](../../../../docs/decisions/0018-webhooks-both-ways.md), [guide 13](../../../../docs/guide/13-webhooks.md)). Its requests aren't counted as attempts; a refused one is 401, and counted.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-signed-delivery](basic-signed-delivery.kav) | basic | positive | A signed delivery reaches the handler with its id |
| [attack-forged](attack-forged.kav) | attack | negative | Another key's signature: 401, the handler doesn't run |
| [edges-only-post](edges-only-post.kav) | edges | negative | `GET` is 405 |
| n/a | places | | no capability; called where the app is built |
| [attack-a-forger-is-counted](attack-a-forger-is-counted.kav) | attack | positive | 15 signed deliveries from one sender pass; a forger gets 401, then 429 |
