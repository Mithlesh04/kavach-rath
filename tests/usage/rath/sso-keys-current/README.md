# rath.sso.Keys.current

`keys.current() -> [Key]` gives the provider's keys held now. It never calls the provider; [`refresh`](../sso-keys-refresh/README.md) does. Documented in [sso.kav](../../../../packages/rath/src/sso.kav) and [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md). The cases need a `Keys`, so they connect to a fake provider (`Needs: net`).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-keys-held](basic-the-keys-held.kav) | basic | positive | One key, `k-1` |
| n/a | forms | | A method: one way to call it |
| n/a | layout | | Made by the tool from other cases |
| n/a | inputs | | It takes nothing |
| n/a | nest | | The chain case uses it inside one expression |
| [chain-key-ids](chain-key-ids.kav) | chain | positive | Ids mapped and joined |
| n/a | places | | It uses no capability |
| [edges-a-rotation-not-yet-fetched](edges-a-rotation-not-yet-fetched.kav) | edges | positive | The old set until a refresh |
| [misuse-a-moment-given](misuse-a-moment-given.kav) | misuse | negative | An argument given |
| n/a | fails | | It never fails |
