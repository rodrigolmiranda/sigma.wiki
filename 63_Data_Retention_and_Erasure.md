# Retention Policies

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Data Class | Default Retention | Rationale | Notes |
|------------|-------------------|----------|-------|
| Raw Message Content | 90 days | Minimise PII risk | Hash persists |
| Poll Votes | Lifetime | Analytical comparatives | Non-PII (hashed voter) |
| Guardian Violations | 1 year | Compliance evidence | Redacted after resolution + period |
| Embeddings | 180 days (rolling) | Cost mgmt & drift | Recompute on demand |


---
← **Back:** [62_Integrations_Catalogue](62_Integrations_Catalogue)
↑ **Up:** [Home](Home)
→ **Next:** [Compliance Roadmap](65_Compliance_Roadmap)
