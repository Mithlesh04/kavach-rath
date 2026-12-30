# auth.oidc.SignIn

`oidc.SignIn { url: String, state: String, nonce: String, verifier: String }`: what a sign-in needs until the provider sends the user back. `start` makes one; keep `state`, `nonce` and `verifier` in a sealed cookie (`auth.session`). Documented in [packages/auth/src/oidc.kav](../../../../packages/auth/src/oidc.kav) and [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-what-start-gives](basic-what-start-gives.kav) | basic | positive | the four fields |
| [forms-a-literal-for-a-test](forms-a-literal-for-a-test.kav) | forms | positive | a literal; `start` in basic |
| n/a | layout | | made by the tool from other cases |
| [edges-kept-through-a-sealed-cookie](edges-kept-through-a-sealed-cookie.kav) | edges | positive | sealed and opened |
| [misuse-verifier-left-out](misuse-verifier-left-out.kav) | misuse | negative | a field left out |
