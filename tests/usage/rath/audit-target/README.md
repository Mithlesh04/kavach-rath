# rath.audit.Target

`audit.Target { method: String, pattern: String, public: Bool, input: Json = json.of(0) }` is a route as the security audit sees it: its method, its pattern, whether it is public, and for a typed route its input record's schema (anything else for a raw one). `App.audit()` makes one per route; a test of a hand-made handler makes them itself for `audit.run`. Documented in [audit.kav](../../../../packages/rath/src/audit.kav) and [guide 8](../../../../docs/guide/08-testing.md#a-security-audit-in-one-line).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-a-route-that-needs-sign-in](basic-a-route-that-needs-sign-in.kav) | basic | positive | Made and read |
| [forms-with-an-input-schema](forms-with-an-input-schema.kav) | forms | positive | With `input:` from `json.schema`, and with its default |
| n/a | layout | | Made by the tool from other cases |
| [edges-root-and-wildcard](edges-root-and-wildcard.kav) | edges | positive | `/` and `/files/*path` targets, audited clean |
| [misuse-public-as-text](misuse-public-as-text.kav) | misuse | negative | Text for `public` |
| [misuse-public-left-out](misuse-public-left-out.kav) | misuse | negative | `public` has no default |
| n/a | attack | | A plain record: the audit's attacks are in [audit-run](../audit-run/README.md) |
