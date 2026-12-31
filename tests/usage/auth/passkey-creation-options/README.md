# auth.passkey.creation_options

`passkey.creation_options(site, site_name, user_id, user_name, challenge, existing: []) -> Json`: the options for `navigator.credentials.create` ([decision 0019](../../../../docs/decisions/0019-passkeys.md), [guide 14](../../../../docs/guide/14-passkeys.md)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-for-a-user](basic-for-a-user.kav) | basic | positive | Site, challenge, no attestation, three algorithms |
| n/a | places | | pure; no capability |
