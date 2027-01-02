---
title: "0010. New services start from a tested template"
nav_order: 10
parent: Decisions
---

{% raw %}
# 0010. New services start from a tested template

- **Status:** Accepted
- **Date:** 2026-11-12

## Context

Developers want to start a service in one command, with the layout, settings, sign-in and tests already right, as `nest new` and `create-…` tools give. A generator written in Kavach would hold the files as strings in which every `{` must be escaped, and a template that isn't built and tested drifts until it breaks.

## Decision

- **`templates/service/`** is a complete small service in the recommended layout (guide chapter 6): settings, the app's state, one feature folder with types, store, handlers and tests, `.env.example`, `.gitignore` and a README. It is a member of Rath's workspace, so `kavach test` checks it like any package.
- **`scripts/new-service.sh`** and its `.ps1` twin copy it to a new folder, give it the new name, and point its dependencies at this Rath checkout (or a git URL given with `--git`).

```
sh scripts/new-service.sh ../shop-api
powershell -File scripts/new-service.ps1 ..\shop-api
```

## Rejected

- **A generator program with templates in strings:** every brace escaped, and the output never compiled until someone runs it.
- **Copying an example:** examples teach one thing each and change for that; a starter must stay plain.

## Consequences

The template is tested on every change; when Rath's API changes, the template changes in the same change. A new top-level folder, `templates/`, is added to the repository map.

{% endraw %}
