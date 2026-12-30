# cors

Usage cases for Rath's `cors` package: cross-origin policies for browsers (the Fetch standard), made hard to get wrong ([package README](../../../packages/cors/README.md), [guide 5](../../../docs/guide/05-security.md#cors)). Pure: no capabilities. It enforces a security rule ([decision 0003](../../../docs/decisions/0003-secure-by-default.md), point 4): origins match exactly or by an explicit `https://*.domain` pattern, `null` is never allowed, `*` with credentials refuses to start, and the `Origin` header is never reflected. The hostile origins of [values.toml](../values.toml) are sent to `allows`, `headers` and `preflight`. Cases count hand-written files plus table rows; a matrix counts once.

| Item | Kind | Cases | About |
|---|---|---|---|
| [policy](policy/README.md) | type | 7 | `Policy`: which sites may call, with safe defaults |
| [policy-error](policy-error/README.md) | type | 4 | `PolicyError`: why a policy is refused |
| [check](check/README.md) | function | 28 | a policy checked at start: every unsafe form refused |
| [allows](allows/README.md) | function | 15 | whether an origin may call; two attack matrices |
| [headers](headers/README.md) | function | 15 | the headers of an ordinary answer; hostile origins never echoed |
| [preflight](preflight/README.md) | function | 19 | the answer to a preflight, or `none`; an attack matrix |

## Open questions

Cases left out until the package's README, the guide or a decision answers these:

1. `check` with an empty `origins` list: accepted (no site may call), or refused as a mistake?
2. An origin with its default port written out (`https://shop.example:443`) against `https://shop.example`: refused as another origin? Browsers never send it, but proxies might.
3. `headers` names an allowed origin as the browser sent it; for `HTTPS://A.EXAMPLE`, is the name sent in capitals, or lowercased?
4. The reason text of `BadOrigin` for a subdomain pattern that isn't `*.` and a domain (`https://*`) is in no README or example; those cases print only the variant.
5. The order of the allow headers after `vary` is not documented; the cases of `headers` print them in the order the code gives, and those of `preflight` read headers by name.
