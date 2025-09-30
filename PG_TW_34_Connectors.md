# Tenant Workspace Page: Connectors

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Field | Value |
|-------|-------|
| Spec Version | 0.1.0 |
| Status | Draft |
| Last Updated | 2025-09-28 |
| Owner | Integrations |
| Page ID | PG:TW:04.1 |

## Purpose

Manage tenant connector instances (auth status, sync health).

## Data Sources

| Source | Type | Fields | Class | PII | Notes |
|--------|------|--------|-------|-----|-------|
| GQL:GetTenantConnectors | GraphQL | connectorId, platform, status, lastSyncAt | Confidential | N | |

## UI Elements

| UI ID | Type | Data | Shape | Class | PII | Notes |
|-------|------|------|-------|-------|-----|-------|
| UI:TW:04.1:01 | Connectors Table | connectors | [{connectorId,platform,status,lastSyncAt}] | Confidential | N | Health badges |
| UI:TW:04.1:02 | Add Connector Button | N/A | {} | Internal | N | Starts wizard |

## Actions & Events

| Action ID | Action | Event | Workflow |
|-----------|--------|-------|----------|
| ACT:TW:04.1:01 | Add Connector | EVT:connector.instance.added | WF:connector-add |
| ACT:TW:04.1:02 | Remove Connector | EVT:connector.instance.removed | WF:connector-remove |


---
← **Back:** [Tenant Workspace Page: Poll Analytics](33_TW_Poll_Analytics)
↑ **Up:** [Home](Home)
→ **Next:** [Tenant Workspace Page: Ask-DB Ask](35_TW_Ask)
