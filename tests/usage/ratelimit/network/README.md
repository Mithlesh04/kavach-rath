# ratelimit.network

`network(address: String) -> String`: the network a client address counts as ([package README](../../../../packages/ratelimit/README.md), [decision 0015](../../../../docs/decisions/0015-production-defaults.md)). An IPv6 address counts by its first 64 bits, which one home or one server holds whole, so stepping through its addresses gives no fresh bucket. Any other text is given back as it is.

| Case | Category | Check | About |
|---|---|---|---|
| [edges.cases.toml](edges.cases.toml) | edges | positive, 7 rows | IPv4; full, short and upper-case IPv6; loopback; IPv4 written as IPv6; not an address |
| [attack-one-home-many-addresses](attack-one-home-many-addresses.kav) | attack | positive | Four addresses of one /64 are one network; the next /64 is another |
| n/a | fails | | it can't fail |
| n/a | places | | no capability |
