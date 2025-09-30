# ID Reference Matrix

> **Status:** Active
> **Owner:** QA Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


Purpose: Single namespace of stable IDs for cross-document traceability (site maps, events, workflows, actions, UI elements, domain aggregates, metrics, tests).

## ID Conventions

| Kind | Pattern | Example |
|------|---------|---------|
| Portal | PORTAL_&lt;SCOPE&gt; | PORTAL_GLOBAL_ADMIN |
| Module | MOD:&lt;PORTAL&gt;:&lt;SEQ&gt; | MOD:GA:01 |
| Page | PG:&lt;PORTAL&gt;:&lt;SEQ&gt;[.&lt;SUB&gt;] | PG:GA:01.1 |
| UI Element | UI:&lt;PAGE&gt;:&lt;SEQ&gt; | UI:GA:01.1:05 |
| Action | ACT:&lt;PAGE&gt;:&lt;SEQ&gt; | ACT:GA:01.1:02 |
| Workflow | WF:&lt;NAME&gt; (kebab) | WF:tenant-onboard |
| Event | EVT:&lt;dotted-domain&gt; | EVT:poll.vote.recorded |
| Aggregate | AGG:&lt;Name&gt; | AGG:Poll |
| Metric | MET:&lt;category&gt;:&lt;name&gt; | MET:rev:arr |
| GraphQL Query | GQL:&lt;operationName&gt; | GQL:GetTenantList |
| SQL View | SQLV:&lt;view_name&gt; | SQLV:vw_tenant_revenue_monthly |

All IDs are immutable once published. Deprecated IDs marked in a future Deprecated section.

## Cross Mapping (Excerpt)

| ID | Domain | Source Doc | Notes |
|----|--------|-----------|-------|
| PG:GA:01.1 | Page | 97_Portal_GA_Sitemap | Tenants List |
| ACT:GA:01.1:02 | Action | 97_Portal_GA_Sitemap | Open Tenant Detail |
| EVT:poll.vote.recorded | Event | 57_Event_Catalog | Poll vote captured |
| MET:rev:arr | Metric | 97_Portal_GA_Sitemap | Annual recurring revenue |
| UI:TW:02.2:03 | UI | 97_Portal_TW_Sitemap | Poll Create Submit Button |


---
← **Back:** [94_Dictionary_Index](94_Dictionary_Index)
↑ **Up:** [Home](Home)
→ **Next:** [Documentation Naming Conventions](96_Naming_Conventions)
