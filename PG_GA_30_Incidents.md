# Global Admin Page: Incidents

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Field | Value |
|-------|-------|
| Spec Version | 0.1.0 |
| Status | Draft |
| Last Updated | 2025-09-28 |
| Owner | SRE |
| Page ID | PG:GA:10.1 |

## Purpose

Track open/closed incidents, SLA timers, remediation actions.

## Data Sources

| Source | Type | Fields | Class | PII | Notes |
|--------|------|--------|-------|-----|-------|
| GQL:GetIncidents | GraphQL | incidentId, severity, status, openedAt, closedAt | Internal | N | Paginated |

## UI Elements

| UI ID | Type | Data | Shape | Class | PII | Notes |
|-------|------|------|-------|-------|-----|-------|
| UI:GA:10.1:01 | Incidents Table | incidents | [{incidentId,severity,status,age}] | Internal | N | Color-coded severity |
| UI:GA:10.1:02 | Detail Drawer | row | {timeline,actions[]} | Internal | N | Poll updates |

## Actions & Events

| Action ID | Action | Event | Workflow |
|-----------|--------|-------|----------|
| ACT:GA:10.1:01 | Close Incident | EVT:incident.closed | WF:incident-close |
| ACT:GA:10.1:02 | Add Timeline Entry | EVT:incident.timeline.added | WF:incident-update |

## Workflow Diagram

```mermaid
sequenceDiagram
  participant Analyst
  participant UI
  participant API
  Analyst->>UI: Close Incident
  UI->>API: mutation closeIncident
  API-->>UI: status=closed
  UI-->>Analyst: Updated row
```



---
← **Back:** [Global Admin Page: Internal Users](29_GA_Internal_Users)
↑ **Up:** [Home](Home)
→ **Next:** [30_Requirements_FR_and_NFR](30_Requirements_FR_and_NFR)
