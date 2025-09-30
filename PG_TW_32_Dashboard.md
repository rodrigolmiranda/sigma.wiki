# Tenant Workspace Page: Dashboard

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Field | Value |
|-------|-------|
| Spec Version | 0.1.0 |
| Status | Draft |
| Last Updated | 2025-09-28 |
| Owner | Product |
| Page ID | PG:TW:01.1 |

## Purpose

Snapshot of engagement, safety, broadcast reach, recent activity.

## Data Sources

| Source | Type | Fields | Class | PII | Notes |
|--------|------|--------|-------|-----|-------|
| Metrics:getTenantDaily | Service | messages_7d, polls_7d, violations_7d | Confidential | N | Aggregated |
| GQL:GetRecentActivity | GraphQL | events{type,ts,actorHash} | Confidential | Y | actor hashed |

## UI Elements

| UI ID | Type | Data | Shape | Class | PII | Notes |
|-------|------|------|-------|-------|-----|-------|
| UI:TW:01.1:01 | KPI Tiles | metrics | [{metric,value,trend}] | Confidential | N | Trend lines |
| UI:TW:01.1:02 | Recent Activity Feed | activity | [{type,ts,actor}] | Confidential | Y | Hash masked |

## Workflow Diagram

```mermaid
sequenceDiagram
  participant User
  participant UI
  participant Metrics
  User->>UI: Load Dashboard
  UI->>Metrics: fetchDailyMetrics
  Metrics-->>UI: metrics JSON
  UI-->>User: Render KPIs
```


---
← **Back:** [Global Admin Page: Global Settings](31_GA_Global_Settings)
↑ **Up:** [Home](Home)
→ **Next:** [Tenant Workspace Page: Poll Analytics](33_TW_Poll_Analytics)
