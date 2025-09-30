# Contract Testing

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


## GraphQL

* Persisted query hash registry.
* Snapshot new schema version each release.
* Break detection: diff vs previous snapshot (CI fail on breaking change w/o RFC).

## Events

* Schema JSON for each event payload in repo.
* Validate required fields & type safety.


---
← **Back:** [API Schema Evolution](45_API_Schema_Evolution)
↑ **Up:** [Home](Home)
→ **Next:** [Component Library](47_Component_Library)
