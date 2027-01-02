# Guide

How to write a service with Rath. Each chapter is short and has code that matches the current API. How Rath works inside is in [design/](../design/README.md).

| # | Chapter | You learn |
|---|---|---|
| 1 | [Getting started](01-quick-start.md) | Installing Kavach and the editor extension, starting a project from the template or by hand, running, testing and building a service with two routes and API docs |
| 2 | [Handlers and input](02-handlers-and-input.md) | Input records, path pieces, query and body, validation |
| 3 | [Errors](03-errors.md) | Error types, statuses, problem details |
| 4 | [API docs](04-api-docs.md) | OpenAPI, Swagger UI, sharing the API with others |
| 5 | [Security](05-security.md) | Sign-in, ownership, CORS, limits, secrets |
| 6 | [Project layout](06-project-layout.md) | Folders and files for a service that grows |
| 7 | [Services](07-services.md) | Calling other services, today and next |
| 8 | [Testing](08-testing.md) | Testing handlers without a server; generated tests |
| 9 | [Settings and data](09-settings-and-data.md) | Typed settings from the environment; PostgreSQL with typed rows; logs, traces and metrics |
| 10 | [Background jobs](10-background-jobs.md) | Jobs with retries, safe to repeat, kept in your database with the change they are about |
| 11 | [Running in production](11-production.md) | Building, settings, HTTPS, proxies, limits, stopping, health checks, a container, and a checklist for the first deploy |
| 12 | [Agent tools](12-agent-tools.md) | Your routes as tools for AI agents (MCP), with their sign-in, roles and limits |
| 13 | [Webhooks](13-webhooks.md) | Checking the webhooks you receive (replays, forged signatures), signing and sending your own safely |
| 14 | [Passkeys](14-passkeys.md) | Signing in with a passkey instead of a password: the four routes, the checks |
