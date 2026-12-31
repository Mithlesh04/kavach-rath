# Usage tests: Rath's format

Rath's usage cases are written in **Kavach's usage-test format**: [Kavach's format.md](https://github.com/Mithlesh04/kavach/blob/main/tests/usage/format.md). Read it first: it gives the case file, the headers, the tables (`.cases.toml`), the matrices (`.matrix.toml`), the categories, the stages and the rules. This page gives only what a library adds to it ([decision 0014](../../docs/decisions/0014-usage-test-corpus.md)).

## Where a case goes

```
tests/usage/<package>/<item>/<category>-<variant>.kav
tests/usage/<package>/<item>/<category>[-<variant>].cases.toml
tests/usage/<package>/<item>/<category>[-<variant>].matrix.toml
tests/usage/habits/<framework>/<category>-<variant>.kav
```

| Group | Holds |
|---|---|
| One folder per package: `url`, `router`, `problem`, `cors`, `config`, `auth`, `ratelimit`, `contract`, `client`, `realtime`, `paging`, `files`, `uploads`, `jobs`, `doctor`, `rath` | Every `pub(out)` item of that package, a folder each |
| `habits` | What people used to other frameworks write (Express, FastAPI, Django, Spring, Gin, Axum, NestJS, Rails), and Rath's way. A folder per framework. |

- **An item** is a `pub(out)` function, type, interface, constant or literal of a package, or a method of one of its types.
- **The `Item:` header** is the name as code reaches it, with the package first: `cors.policy`, `rath.App.route`, `auth.jwt.sign`, `router.segments`. A name the package's root offers again (`pub(out) use`) is written from the root: `rath.bearer`, not `rath.secure.bearer`.
- **The folder is the `Item:` name without the package**, each `.` a `-`, in `kebab-case`: `cors.policy` is `cors/policy/`, `rath.App.route` is `rath/app-route/`, `router.PathError` is `router/path-error/`, `rath.secure.request_id` is `rath/secure-request-id/`. The rule is mechanical, so two items never share a folder and a tool can find the folder from the item.
- **A type and a function with the same name** (`Route` and `route`) would share a folder: the type's gets `-type` (`contract/route/`, `contract/route-type/`; `rath/app/` for `rath.app`, `rath/app-type/` for `rath.App`).
- **A habit case** names the Rath item it is about in `Item:` (`rath.App.post`), not the other framework; the framework is in its folder and its `About:`. A habit that doesn't compile is `misuse`, with `Fix:`. One that compiles but behaves unlike the other framework (sign-in by default, unknown fields refused) is `recipes`, and its `About:` says what the other framework would have done.
- **A case that uses several packages** goes under the item it is about. Every other item it uses goes in `Uses:`. A whole app, with routes, sign-in and limits, is about `rath.App` and goes under `rath/app-type/`.
- **The path is the case's ID**, without the extension: `cors/policy/attack-null-origin`. Never rename it.

## The project a case runs in

Every case runs as a project made from [project.toml](project.toml): it depends on every Rath package, each with the capabilities its README asks for. So a case starts with `use rath` and needs no `File: kavach.toml`.

- A case that needs other grants, or none, gives its own `File: kavach.toml`. That file replaces `project.toml` for this case.
- `{repo}` is the repository's root; the runner puts in the absolute path wherever it appears: in `project.toml`, in a case's `File:` texts, and in a table's or matrix's `files`.
- `project.toml` turns the console log off (`[log] console = false`): Rath logs every request with a random id and a time, which no expected output can match. A case about log lines gives its own `File: kavach.toml` with the console on, and prints nothing else that varies.
- A case may give more files with `File: src/<name>.kav`, as in Kavach's format.
- **Fixtures.** Code that many cases need, such as a fake identity provider, is written once in `tests/usage/fixtures/<name>.kav`. A case asks for it with `Fixture: <name>`, one line per fixture, and the runner copies it to `src/<name>.kav`; the case then says `use <name>`. Table and matrix key: `fixtures = ["<name>"]`. A fixture is plain Kavach with no headers, and never a case.

## One more category: `attack`

| Category | It asks | For `cors.policy` |
|---|---|---|
| `attack` | Correct app code meets hostile input; Rath must refuse it, and the answer must leak nothing | an `Origin: null` preflight is refused |

- Every security rule ([AGENTS.md section 4](../../AGENTS.md#4-security-rules)) gets at least one `attack` case, in the folder of the item that enforces it.
- An attack case prints what came back (status, the headers that matter, the body) and its `expect output` shows the refusal.
- An attack case never needs the network. In `rath` it sends its request through `app.handle` (below); in a foundation package, which has no app, it calls the item directly with the hostile value.

An attack case's kind is worked out from its `expect` lines, as every case's is: one that prints the refusal is `positive` (the refusal is the right result); one refused when compiling is `negative`; one that ends in a panic is `failure`. The README's Check column gives that kind; the category already says it is an attack.

A case whose whole check is a `test` block says `Stages: check, fmt, test` and `expect test pass`.

`attack` comes after `fails` in an item's README. Every other category is Kavach's, in Kavach's order.

## Required categories

| Kind of item | Required |
|---|---|
| function, method | `basic`, `inputs`, `edges`, `misuse`, and `chain` or `nest` when it gives a value |
| type (record, union, interface) | `basic`, `forms` (every way to make one: literal, constructor, defaults), `edges`, `misuse` |
| constant | `basic`, `nest`, `edges`, `misuse` |
| an item that enforces a security rule | also `attack` |
| an item with a capability (`uses Net`) | also `places` (handler, `test`, task, `main`) |
| an item with limits (sizes, counts, time) | also `edges` at the limit, one under it and one past it |

An item's README marks a category that can't apply as `n/a`, with the reason, as in Kavach's format.

A `misuse` case is refused when compiling (`expect compile error`), or, when the broken `require` gets a value the compiler can't see, with a panic (`expect panic`). Either way it has `Fix:`.

- **A broken `require` with a written value** is a compile error, `always-fails` (Kavach's spec 7.7). A case that expects the panic takes the value through a parameter of a function in the case.
- **A missing `uses`** is an error only in a `pub fn`, on its `fn` line; a clause that leaves a capability out has the error where the capability is used (Kavach's spec 8.1). Private functions may leave `uses` out, and `main` may use everything.

## Requests without a server

A case about the HTTP path builds an app, readies it, and calls `handle`, as Rath's own tests do ([guide 8](../../docs/guide/08-testing.md#testing-the-whole-app)):

```kavach
// Item: rath.App.get
// Category: basic
// About: A GET route answers its path with the handler's value as JSON.
// Spec: guide 1, guide 2
// Since: 0.1.0
// Source: ai
// Schema: 1
// expect output: 200
// expect output: {"text":"hello"}

use rath
use rath.{Access, ApiError, Ctx, NoInput, NoState}

type Hello {
    text: String
}

fn hello(_: NoInput, _: Ctx<NoState>) -> Hello ! ApiError {
    Hello(text: "hello")
}

fn main() {
    const app = rath.new().get("/hello", hello, access: Access.Public).ready() catch e => panic(`{e}`)
    const answer = app.handle(rath.request("GET", "/hello"))
    print(answer.status)
    print(answer.body.text() ?? "")
}
```

- No port is opened, so such a case needs no `Needs: net`. A case that really listens says `Needs: net` and runs only in a throwaway container.
- Print only what the case is about. A header the case doesn't check, such as a request id, is random and never printed.
- A case that needs time uses a fake clock or a fixed value; one that needs randomness, a seeded one. Never the real clock.

## Headers that differ from Kavach's

| Header | In Rath |
|---|---|
| `Spec:` | Where the expected result comes from, separated by commas: `guide N` (a chapter of [docs/guide](../../docs/guide/README.md)), `decision NNNN`, `design <page>` (a page of [docs/design](../../docs/design/README.md)), `readme <package>`, `contract` (the item's own `require`, `ensure` and `example` clauses), or `kavach N.N` (a section of Kavach's spec) |
| `Since:` | Rath's version when the case was added. Cases written before Rath 1.0 say `0.1.0`. |
| `Item:` | The package first: `cors.policy`, `rath.App.route` |
| `Uses:` | Other items, Rath's and Kavach's: `rath.request, std.json.parse` |

Every other header is Kavach's, with the same meaning: `Category:`, `About:`, `Source:`, `Schema:`, `Changed:`, `Fix:`, `Known-bug:`, `Needs:`, `Only:`, `File:`, `Stdin:`, `Command:`, `Expect-file:`, `Stages:`, `Env:`, `Deprecated:`.

## Shared values

[values.toml](values.toml) holds what many tables and matrices use: HTTP methods, statuses, path attacks, header attacks, origins, body shapes and tokens. Read them with `rows_from = "values"` in a table or `{ from = "values", family = "..." }` in a matrix axis. Expected results stay in the case: one value may pass one item and be refused by another. When each value of an axis needs its own expected result, write the axis inline, values and results together, even if that repeats a value from `values.toml`.

- **Two forms of a text value.** A body or header value has its text as sent (`body`, `value`), for `stdin` and `files`, and `code`, the same text written for a Kavach backtick template (`\{` for `{`, `\n` for a line break). Put `{body.code}` inside a template, and `{body.body}` in `stdin`.
- **Choosing values by name:** `where = { family = "body-shape", name = ["unknown-field", "empty"] }` in a table, and the same keys in a matrix axis, as Kavach's `where` takes any column.
- **Braces next to a field:** keep a field away from a literal brace (`\{ {x}`, not `\{{x}`): `{{` is read first, so `\{{x}` is not what it looks like.

A matrix over the request pipeline:

```toml
schema = 1
item = "rath.App.post"
category = "attack"
about = "A POST to a signed-in route with {token.name} token and a {body.name} body is answered {want}."
spec = "decision 0003, guide 2"
since = "0.1.0"
source = "ai"
strength = "pairwise"
```

## Where the expected result comes from

From Rath's guide, design, decision records, the package README and the item's own contracts, **never from a run**. When none of them says what must happen, don't guess: add the question to the **Open questions** section of the group's README, and leave the case out. A maintainer's answer goes into the package's README or the guide, and then the case is written.

## Names, places and text

Cases use international names and things, not ones from a single country, so readers anywhere (and AI models trained on the corpus) see Rath, not a place.

| Kind | Use |
|---|---|
| People | Anna, Liam, Maria, Kenji, Omar, Ivan, Elena, Carlos, Tom |
| Things to buy | soda, muffin, pen |
| Money | euros and cents (`EUR`) |
| Places | Berlin, Paris, Lisbon, New York |
| Text past ASCII | Japanese (`日本語`), emoji, accents (`café`) |

- A replacement keeps the length, and the counts of code points and bytes, when the case tests them.
- A real time zone stays when the case tests its offset. `Asia/Kolkata` stays for its half-hour offset (09:00 there is 03:30 UTC).
- A signed token is signed again when its claims change, never edited by hand.

## READMEs

- **A group's README** (`tests/usage/<package>/README.md`): a paragraph on the package, then one row per item folder: `| Item | Kind | Cases | About |`, then **Open questions**.
- **An item's README**: a paragraph (what it is, its signature, where it is documented), then one row per case, table or matrix: `| Case | Category | Check | About |`, with `n/a` rows for categories that can't apply, as in Kavach's format.
- Kavach's `kavach-usage-corpus` tool will write these tables once it can read this corpus (K49). Until then they are written by hand, in the same form.

## How big it may grow

- A folder holds one item. An item with many cases splits them by category, never by number: `edges-*.kav`, `edges.cases.toml`.
- Prefer a table to near-identical files, and a matrix to near-identical tables. Twenty `.kav` files that differ in one value are one table.
- A matrix's combinations are made by the tool when it runs, never stored. A million combinations stay one file in git.
- Indexes count a table or a matrix once, so no README passes 500 lines.
