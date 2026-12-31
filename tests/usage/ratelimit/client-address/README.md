# ratelimit.client_address

`client_address(peer: String, forwarded_for: String?, trusted: [String]) -> String`: the address of the client behind `x-forwarded-for`, believing the header only from `trusted` proxies. Walking from the right, it is the first address that isn't a trusted proxy. A request straight from a client (its peer not trusted) is that peer, whatever the header claims; a port on the peer is dropped. This enforces the security rule that a client can't choose its own bucket ([package README](../../../../packages/ratelimit/README.md), [guide 5](../../../../docs/guide/05-security.md#rate-limits), [security model](../../../../docs/design/security-model.md)).

| Case | Category | Check | About |
|---|---|---|---|
| [basic-behind-a-proxy](basic-behind-a-proxy.kav) | basic | positive | the contract's second example |
| [inputs.cases.toml](inputs.cases.toml) | inputs | positive, 4 rows | the header as a literal, a variable, an optional, the request's header |
| [nest-a-bucket-name](nest-a-bucket-name.kav) | nest | positive | inside a bucket name |
| [edges.cases.toml](edges.cases.toml) | edges | positive, 9 rows | ports, IPv6, two proxies, no header, an empty one, every hop a proxy, no proxies listed |
| [misuse-proxies-as-text](misuse-proxies-as-text.kav) | misuse | negative | one proxy is still a list |
| [misuse-host-only-not-offered](misuse-host-only-not-offered.kav) | misuse | negative | `host_only` is `pub`, not `pub(out)` |
| n/a | fails | | pure, with no error type |
| [attack.cases.toml](attack.cases.toml) | attack | positive, 7 rows | forged headers from a client that isn't a proxy |
| [attack.matrix.toml](attack.matrix.toml) | attack | positive, matrix (pairwise) | peer form × forged header × proxies listed |
| [attack-forged-left-part-behind-a-proxy](attack-forged-left-part-behind-a-proxy.kav) | attack | positive | read from the right, so forged left parts are ignored |
| [attack-a-lookalike-proxy](attack-a-lookalike-proxy.kav) | attack | positive | `10.0.0.10` is not `10.0.0.1` |
| [recipes-limit-each-client-behind-a-proxy](recipes-limit-each-client-behind-a-proxy.kav) | recipes | positive | a bucket per client behind a load balancer |
