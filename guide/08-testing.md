---
title: "8. Testing"
nav_order: 8
parent: Guide
---

{% raw %}
# 8. Testing

## Handlers are functions: call them

`rath.context(state, user)` makes the context a handler needs. No server runs, and nothing is mocked:

```kavach
use rath
use rath.{User}
use store

fn as_user(s: Store, id: String) -> Ctx<Store> {
    rath.context(s, User(id: id))
}

test "another user's order is not found" {
    const s = store.new()
    const made = create(NewOrder(item: "pen", qty: 2), as_user(s, "anna")) catch e => panic(`{e}`)
    const seen = get(OrderRef(id: made.id), as_user(s, "liam")) catch e => {
        assert e == OrderError.NotFound
        made
    }
    assert seen == made
}
```

Put such stories in `handlers.test.kav` beside `handlers.kav` (Kavach spec 11.8).

## Most tests write themselves

`kavach test` generates tests from what you already wrote (Kavach chapter 11):

- **Invariants** on input records: generated values that break them must be refused, and values that keep them accepted.
- **`example` clauses** on business rules are run and shown in docs:

  ```kavach
  pub fn total(qty: Int, price: Decimal) -> Decimal
      require qty > 0
      example total(3, 2.50) == 7.50
  { … }
  ```

- **Every function** is called with generated inputs and checked for crashes; a crash comes with its smallest input and suggested fixes.
- **Capabilities** (a database, the network) are faked automatically in generated tests.

So validation, business rules and crash safety need almost no hand-written tests. Write `test` blocks for stories: sign up, order, cancel.

## Testing the whole app

To test routing, sign-in and input checks together, call `handle` on a ready app with a `Request` value. `rath.request(method, path, body:, token:, headers:)` makes one: `body` is sent as JSON and `token` as a bearer token. Rath's own tests do this (`packages/rath/src/pipeline.test.kav`):

```kavach
const app = my_app().ready() catch e => panic(`{e}`)
assert app.handle(rath.request("GET", "/orders/7")).status == 401
const placed = app.handle(rath.request("POST", "/orders", body: `\{"item":"pen"}`, token: "t-anna"))
assert placed.status == 201
```

## A security audit in one line

`app.audit()` sends the attacks a tester would try to every route, through the app's own `handle`, and lists what came back wrong: a route that needs sign-in but answers without credentials, an answer without the safety headers, a forged request id that comes back, a CORS preflight from any site that is allowed, a path trick that isn't refused, an unknown path that isn't a problem-details 404, and, on public routes that take a body, a field the input doesn't have (`is_admin`) that is accepted (mass assignment).

```kavach
test "the app passes Rath's security audit" {
    const app = my_app().ready() catch e => panic(`{e}`)
    assert app.audit() == []
}
```

It matters most for raw routes, which build their own answers.

## Running

```
kavach test                 # every test, example and generated test
kavach test --deep          # many more generated cases, before a release
```

{% endraw %}
