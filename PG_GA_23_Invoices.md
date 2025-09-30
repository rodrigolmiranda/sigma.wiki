# Global Admin Page: Invoices

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Field | Value |
|-------|-------|
| Spec Version | 0.1.0 |
| Status | Draft |
| Last Updated | 2025-09-28 |
| Owner | Finance Ops |
| Page ID | PG:GA:02.2 |

## Purpose

List and export tenant invoices for auditing & finance reconciliation.

## Data Sources

| Source | Type | Fields | Notes | Class | PII |
|--------|------|--------|-------|-------|-----|
| GQL:GetInvoices | GraphQL | invoiceId, tenantId, total, status, period | Paginated | Confidential | N |
| SQLV:vw_invoice_totals | View | invoice_id, line_count | Precomputed lines | Confidential | N |

## UI Elements

| UI ID | Type | Data | Shape | Class | PII | Notes |
|-------|------|------|-------|-------|-----|-------|
| UI:GA:02.2:01 | Table Invoices | GQL:GetInvoices | [{invoiceId,tenantId,total,status,period}] | Confidential | N | Filterable |
| UI:GA:02.2:02 | Export Button | Selection | {invoiceIds[]} | Internal | N | Batch export |

## Actions & Events

| Action ID | Action | Event | Workflow |
|-----------|--------|-------|----------|
| ACT:GA:02.2:01 | Export Invoices | EVT:invoice.export.created | WF:invoice-export |

## Workflow Diagram

```mermaid
sequenceDiagram
  participant Admin
  participant UI
  participant Billing
  Admin->>UI: Select invoices
  UI->>Billing: requestExport(ids)
  Billing-->>UI: exportJobId
  UI->>Billing: poll status
  Billing-->>UI: download link
```



---
← **Back:** [Global Admin Page: Plans Catalog](22_GA_Plans_Catalog)
↑ **Up:** [Home](Home)
→ **Next:** [Global Admin Page: Usage Overview](24_GA_Usage_Overview)
