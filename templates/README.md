# Templates

Starting points for new projects, kept working: each is a member of the workspace, so `kavach test` checks it ([decision 0010](../docs/decisions/0010-a-starter-template.md)).

| Template | What | Start one with |
|---|---|---|
| [service](service/README.md) | An API service laid out by feature: settings, JWT sign-in, one feature with its tests | `sh scripts/new-service.sh ../my-api` (Windows: `scripts/new-service.ps1`) |
