# realtime.address_of

`address_of(r: Request) -> String`: the client's address without its port, as a room's member key for an app without sign-in ([package README](../../../../packages/realtime/README.md), [decision 0015](../../../../docs/decisions/0015-production-defaults.md)). Behind a proxy it is the proxy's: key members by the user's id there.

| Case | Category | Check | About |
|---|---|---|---|
| [edges.cases.toml](edges.cases.toml) | edges | positive, 6 rows | IPv4 and IPv6, with and without a port; no peer gives `""` |
| [recipes-key-room-members](recipes-key-room-members.kav) | recipes | positive | Members keyed by address: one client's fifth connection drops its own first one |
| n/a | fails | | it can't fail |
| n/a | places | | no capability |
