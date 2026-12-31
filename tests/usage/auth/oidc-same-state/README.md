# auth.oidc.same_state

`oidc.same_state(expected: String, given: String) -> Bool`: whether the `state` the provider sent back is the one this sign-in made, compared in constant time. Without it, an attacker could finish their own sign-in in a victim's browser (login CSRF). Documented in [the auth README](../../../../packages/auth/README.md#single-sign-on-authoidc-authjwk), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [packages/auth/src/oidc.kav](../../../../packages/auth/src/oidc.kav).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-the-state-sent-back](basic-the-state-sent-back.kav) | basic | positive | the contract's examples |
| n/a | forms | | one function form |
| n/a | layout | | made by the tool from other cases |
| [inputs-from-a-sign-in](inputs-from-a-sign-in.kav) | inputs | positive | a `SignIn`'s state |
| n/a | types | | takes `String`s, gives `Bool` |
| [nest-in-a-guard](nest-in-a-guard.kav) | nest | positive | inside `if not` |
| n/a | chain | | gives a `Bool`; covered by nest |
| n/a | places | | pure, no capability |
| [edges-near-misses.cases.toml](edges-near-misses.cases.toml) | edges | positive, 6 rows | a prefix, a longer copy, another case, a space, empty, both empty |
| [misuse-one-state-only](misuse-one-state-only.kav) | misuse | negative | an argument left out |
| n/a | fails | | never fails |
| [attack-another-sign-ins-state](attack-another-sign-ins-state.kav) | attack | positive | an attacker's own state |
| n/a | recipes | | the sign-in recipe is under `oidc-check-id-token` |
| n/a | stages | | no `require` |
