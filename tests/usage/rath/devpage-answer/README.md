# rath.devpage.answer

`devpage.answer(r: Request, p: Problem) -> Response`, in the module `rath.devpage`, is the answer `App.dev_errors` gives a server error: `p` as an HTML page when `r` accepts `text/html` (a browser), else as the problem itself (`application/problem+json`). The page shows text as it is, escaped. Documented by its own `example` clauses (`packages/rath/src/devpage.kav`) and [guide 3](../../../../docs/guide/03-errors.md#seeing-server-errors-while-developing); `Problem` is the [problem package's](../../../../packages/problem/README.md).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-page-for-a-browser](basic-page-for-a-browser.kav) | basic | positive | A browser gets an HTML page with the detail |
| n/a | forms | | a function with one form |
| [inputs-accept.cases.toml](inputs-accept.cases.toml) | inputs | positive, 5 rows | `text/html` (alone or first) is a page; JSON, empty or no `accept` is a problem |
| [nest-status-of-the-answer](nest-status-of-the-answer.kav) | nest | positive | The content type read in the same expression |
| [edges-status-kept.cases.toml](edges-status-kept.cases.toml) | edges | positive, 4 rows | The page keeps the problem's status, 400 to 599 |
| [misuse-detail-text-for-problem](misuse-detail-text-for-problem.kav) | misuse | negative | Text where the `Problem` goes |
| [attack-script-in-detail](attack-script-in-detail.kav) | attack | failure | A `<script>` in the detail is escaped |
| n/a | fails | | it can't fail; it builds a value |
| n/a | places | | no capability |
| n/a | stages | | no `require`; the same at every stage |
