# rath.App.mcp

`app.mcp(tools: [String], path: "/mcp", name: "") -> App<S>` serves the routes named in `tools` (`"GET /orders/:id"`) as tools for AI agents over the Model Context Protocol ([decision 0017](../../../../docs/decisions/0017-agent-tools-from-routes.md), [guide 12](../../../../docs/guide/12-agent-tools.md)). Each call goes through the app as a request to its route.

| Case | Category | Check | About |
|---|---|---|---|
| [basic-list-and-call](basic-list-and-call.kav) | basic | positive | One tool listed and called; structured content |
| [attack-route-not-named](attack-route-not-named.kav) | attack | negative | A route not named isn't listed and can't be called |
| [attack-other-site](attack-other-site.kav) | attack | negative | A web page on another site gets 403 |
| [fails-no-such-tool](fails-no-such-tool.kav) | fails | negative | A name that is no route: `StartError.NoSuchTool` |
| [misuse-no-tools](misuse-no-tools.kav) | misuse | negative | An empty list breaks the contract |
| n/a | places | | no capability; called where the app is built |

## Open questions

- Sign-in, roles and the tools each caller sees are tested in `packages/rath/src/mcp.test.kav`; cases for them need an `auth` function of their own each, so they wait for the full run to show the cost.
