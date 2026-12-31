# auth.webhook.target_ok

`webhook.target_ok(url: String) -> Bool` says whether a sender may post a webhook to `url`: `https://`, no user name, and no host on the sender's own network ([decision 0018](../../../../docs/decisions/0018-webhooks-both-ways.md)).

| Case | Category | Check | About |
|---|---|---|---|
| [attack-addresses.cases.toml](attack-addresses.cases.toml) | attack | both, 14 rows | Public addresses allowed; loopback, private, link-local, shared, hidden numbers and user names refused |
| n/a | places | | pure; no capability |

## Open questions

- A host name that resolves to a private address isn't refused: that waits for Kavach (K51 in [kavach-needs.md](../../../../docs/kavach-needs.md)).
