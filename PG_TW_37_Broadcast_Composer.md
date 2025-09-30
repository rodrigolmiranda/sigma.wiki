# Tenant Workspace Page: Broadcast Composer

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Field | Value |
|-------|-------|
| Spec Version | 0.1.0 |
| Status | Draft |
| Last Updated | 2025-09-28 |
| Owner | Messaging Team |
| Page ID | PG:TW:06.1 |

## Purpose

Compose outbound multi-platform broadcast message.

## Data Sources

| Source | Type | Fields | Class | PII | Notes |
|--------|------|--------|-------|-----|-------|
| GQL:GetBroadcastPlatforms | GraphQL | platform, enabled | Confidential | N | Per tenant |

## UI Elements

| UI ID | Type | Data | Shape | Class | PII | Notes |
|-------|------|------|-------|-------|-----|-------|
| UI:TW:06.1:01 | Message Editor | form | {text} | Confidential | N | 2k char limit |
| UI:TW:06.1:02 | Platform Selector | platforms | [{platform,enabled}] | Confidential | N | Multi-select |
| UI:TW:06.1:03 | Send Button | form state | {disabled} | Internal | N | Validates length |

## Actions & Events

| Action ID | Action | Event | Workflow |
|-----------|--------|-------|----------|
| ACT:TW:06.1:01 | Send Broadcast | EVT:broadcast.created | WF:broadcast-send |

## Workflow Diagram

```mermaid
sequenceDiagram
  participant User
  participant UI
  participant API
  participant Queue
  User->>UI: Send Broadcast
  UI->>API: mutation createBroadcast
  API->>Queue: enqueue delivery jobs
  API-->>UI: broadcastId
  UI-->>User: Confirmation
```


---
← **Back:** [Tenant Workspace Page: Ask-DB Sources](36_TW_Ask_Sources)
↑ **Up:** [Home](Home)
→ **Next:** [Tenant Workspace Page: Broadcast History](38_TW_Broadcast_History)
