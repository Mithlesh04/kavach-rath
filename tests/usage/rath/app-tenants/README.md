# rath.App.tenants

`app.tenants(by: Tenancy, known: every name) -> App<S>` names each request's tenant, from its subdomain or a header ([decision 0020](../../../../docs/decisions/0020-tenants.md), [guide 5](../../../../docs/guide/05-security.md#tenants)). A user of another tenant gets 403; none, or one `known` refuses, 404.

| Case | Category | Check | About |
|---|---|---|---|
| [attack-tenant-hopping.cases.toml](attack-tenant-hopping.cases.toml) | attack | both, 7 rows | Her own tenant, another's, unknown ones and look-alike hosts |
| n/a | places | | no capability; called where the app is built |
| [inputs-a-limit-per-tenant](inputs-a-limit-per-tenant.kav) | inputs | positive | `By.Tenant`: each tenant its own bucket |
