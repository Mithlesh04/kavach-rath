# rath.NoState

`type NoState {}` is the state of an app that has none: `rath.new()` makes an `App<NoState>`, and its handlers take `Ctx<NoState>`. Documented in [guide 2](../../../../docs/guide/02-handlers-and-input.md#no-input-no-state) and the [rath README](../../../../packages/rath/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-app-with-no-state](basic-app-with-no-state.kav) | basic | positive | `rath.new()` and a `Ctx<NoState>` handler |
| [forms.cases.toml](forms.cases.toml) | forms | positive, 2 rows | `rath.new()` and `rath.app(NoState())` |
| [forms-in-a-test-context](forms-in-a-test-context.kav) | forms | positive | `rath.context(NoState(), user)` in a test |
| [edges-equal](edges-equal.kav) | edges | positive | Every `NoState` equals every other |
| [misuse-handler-wants-state](misuse-handler-wants-state.kav) | misuse | negative | A `Ctx<Shop>` handler on `rath.new()` |
| [../ctx/misuse-state-field-it-lacks](../ctx/misuse-state-field-it-lacks.kav) | misuse | negative | A field read from `NoState` |
| n/a | fails | | It can't fail |
| n/a | attack | | It enforces nothing |
