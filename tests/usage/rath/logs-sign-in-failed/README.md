# rath.logs.SignInFailed

`logs.SignInFailed { reason: String }` is the log event of a single sign-on that failed, and why: the browser sees only a plain 401, the reason goes to the log at `warn`. Documented in [logs.kav](../../../../packages/rath/src/logs.kav), [decision 0011](../../../../docs/decisions/0011-single-sign-on-in-the-framework.md) and [guide 5](../../../../docs/guide/05-security.md#single-sign-on).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-made-and-printed](basic-made-and-printed.kav) | basic | positive | Made and printed |
| [forms-logged-with-log-warn](forms-logged-with-log-warn.kav) | forms | positive | Logged with `log.warn` |
| n/a | layout | | Made by the tool from other cases |
| [edges-empty-reason](edges-empty-reason.kav) | edges | positive | An empty reason |
| [misuse-no-reason](misuse-no-reason.kav) | misuse | negative | No reason |
| [misuse-a-secret-reason](misuse-a-secret-reason.kav) | misuse | negative | A secret in the reason |
| n/a | attack | | A plain record; failed sign-ins are attacked in [signon-finish](../signon-finish/README.md) |
