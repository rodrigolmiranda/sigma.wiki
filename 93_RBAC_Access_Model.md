# 93_RBAC_Access_Model

> **Status:** Active
> **Owner:** Security Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Defines role-based access control policies for portals, pages, and actions across the SIGMA platform.

| Module/Page | Owner | Admin | Moderator | Analyst | Viewer |
|-------------|-------|-------|----------|---------|--------|
| Dashboard | M | M | R (limited) | R | R |
| Connectors | M | M | - | - | - |
| Polls Manage | M | M | C (close) | R | - |
| Guardian Rules | M | M | S | - | - |
| Guardian Queue | M | M | M | R (redacted) | R (more redacted) |
| Ask‑DB Sources | M | M | S | R | - |
| Broadcasts | M | M | - | D | - |
| Analytics Reports | M | M | R (limited) | M | R |
| Users & Roles | M | M | - | - | - |
| Billing | M | M | - | - | - |

Legend: M=Manage, R=Read, C=Close, S=Suggest, D=Draft.

## Page-Level Permissions

| Page ID | Portal | Owner | Admin | Moderator | Analyst | Viewer |
|---------|--------|-------|-------|-----------|---------|--------|
| PG:GA:01.1 | Global Admin | Full | Full | - | - | - |
| PG:GA:02.1 | Global Admin | Full | Full | - | - | - |
| PG:TW:01.1 | Tenant | Full | Full | Read | Read | Read |
| PG:TW:02.1 | Tenant | Full | Full | Manage | Read | - |
| PG:TW:02.2 | Tenant | Full | Full | Create | - | - |

## Action-Level Permissions

| Action ID | Description | Owner | Admin | Moderator | Analyst | Viewer |
|-----------|-------------|-------|-------|-----------|---------|--------|
| ACT:GA:01.1:01 | Create Tenant | ✓ | ✓ | - | - | - |
| ACT:GA:01.1:03 | Suspend Tenant | ✓ | ✓ | - | - | - |
| ACT:TW:02.1:01 | Create Poll | ✓ | ✓ | ✓ | - | - |
| ACT:TW:02.1:02 | Close Poll | ✓ | ✓ | ✓ | - | - |

## Cross-References

- [Portal Sitemaps](97_Portal_GA_Sitemap) — Page and action definitions
- [Dictionary Index](94_Dictionary_Index) — Permission label translations
- [Traceability Matrix](91_Traceability_Matrix) — RBAC testing coverage


---
← **Back:** [92_Evidence_Ledger](92_Evidence_Ledger)
↑ **Up:** [Home](Home)
→ **Next:** [94_Dictionary_Index](94_Dictionary_Index)
