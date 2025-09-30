# Global Admin Portal Sitemap

> **Status:** Active
> **Owner:** QA Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


Portal ID: PORTAL_GLOBAL_ADMIN ("GA")

Scope: Internal / owner-level multi-tenant administration: tenants, plans, revenue, platform health, compliance, rollouts.

## Module Index

| Module ID | Name | Purpose | Key Pages | Core Aggregates | Primary Metrics |
|-----------|------|---------|-----------|-----------------|-----------------|
| MOD:GA:01 | Tenants & Onboarding | Manage tenant lifecycle | PG:GA:01.1 Tenants List; PG:GA:01.2 Tenant Detail | Tenant, User | tenant_count_active, churn_rate |
| MOD:GA:02 | Plans & Billing | Plan catalog & invoices | PG:GA:02.1 Plans; PG:GA:02.2 Invoices | Plan, Subscription, Invoice | mrr, arr, ltv, arpu |
| MOD:GA:03 | Revenue & Finance | Financial KPIs | PG:GA:03.1 Revenue Dashboard | Subscription, Invoice | mrr, arr, churn_rate, ltv |
| MOD:GA:04 | Usage & Entitlements | Usage-based allocation | PG:GA:04.1 Usage Overview | UsageRecord, AddOnEntitlement | message_volume, poll_usage |
| MOD:GA:05 | Platform Health | Operational metrics | PG:GA:05.1 Health Dashboard | IngestStat, QueueStat | ingest_latency_p95, queue_depth |
| MOD:GA:06 | Compliance & Security | Audit & policy status | PG:GA:06.1 Compliance Overview | AuditEvent, RetentionPolicy | audit_events_last_24h |
| MOD:GA:07 | Feature Flags & Rollouts | Control experimental features | PG:GA:07.1 Flags | FeatureFlag | flags_active |
| MOD:GA:08 | Integrations Registry | Global connector status | PG:GA:08.1 Connectors | ConnectorDefinition | connectors_active |
| MOD:GA:09 | Internal Users & Roles | Internal staff RBAC | PG:GA:09.1 Users | InternalUser | internal_user_active |
| MOD:GA:10 | Support & Incidents | Incident oversight | PG:GA:10.1 Incidents | Incident | open_incidents |
| MOD:GA:11 | Settings | Global configuration | PG:GA:11.1 Global Settings | GlobalConfig | config_version |

 
## Page Detail: Tenants List

Page ID: PG:GA:01.1
Purpose: List tenants with key health & financial indicators.

### Data Sources (Tenants List)

| Query/Source | Type | ID | Fields (Key) | Notes |
|--------------|------|----|--------------|-------|
| GQL:GetTenantList | GraphQL Query | GQL:GetTenantList | tenantId, name, status, planId, churnRiskScore | Filter & pagination |
| SQLV:vw_tenant_financials | SQL View | SQLV:vw_tenant_financials | tenant_id, mrr, arr, ltv, arpu | Pre-aggregated monthly refresh |
| SQLV:vw_tenant_usage_daily | SQL View | SQLV:vw_tenant_usage_daily | tenant_id, messages_30d, polls_30d | Rolling 30d activity |

### UI Elements (Tenants List)

| UI ID | Type | Data Source | Shape (Excerpt) | Notes |
|-------|------|-------------|-----------------|-------|
| UI:GA:01.1:01 | Table "Tenants" | GQL:GetTenantList + joined financial views | [{tenantId, name, status, planName, mrr, messages30d}] | Virtual scroll |
| UI:GA:01.1:02 | Filter Bar | N/A | {status[], planId, searchTerm} | Debounced search |
| UI:GA:01.1:03 | Column: Risk Badge | churnRiskScore | {score, band} | Color-coded |
| UI:GA:01.1:04 | Action Menu | Row context | {actions[]} | Conditional by status |
| UI:GA:01.1:05 | Pagination | GQL metadata | {page, size, total} | Standard |

### Actions & Events (Tenants List)

| Action ID | Action | Trigger | Event Emitted | Workflow | Error Codes | Test IDs |
|-----------|--------|---------|---------------|----------|-------------|----------|
| ACT:GA:01.1:01 | Create Tenant | Button | EVT:tenant.created | WF:tenant-onboard | ERR:AUTH:0001, ERR:VAL:0010 | TEST:e2e:GA:01.1:create-tenant |
| ACT:GA:01.1:02 | Open Tenant Detail | Row click | (none) | WF:tenant-drill | - | TEST:e2e:GA:01.1:open-detail |
| ACT:GA:01.1:03 | Suspend Tenant | Menu item | EVT:tenant.suspended | WF:tenant-status-change | ERR:BIZ:0002 | TEST:e2e:GA:01.1:suspend-tenant |
| ACT:GA:01.1:04 | Resume Tenant | Menu item | EVT:tenant.resumed | WF:tenant-status-change | ERR:AUTH:0003 | TEST:e2e:GA:01.1:resume-tenant |

### Domain Aggregates Referenced

| Aggregate | Read/Write | Fields (Key) | Invariants |
|-----------|-----------|--------------|------------|
| Tenant | R/W (create,suspend,resume) | tenantId, name, status, planId | status ∈ {active,suspended} |
| Subscription | R | planId, startDate, renewalDate | Renewal > startDate |

### Metrics Mapped

| Metric ID | Description | Source |
|-----------|-------------|--------|
| MET:ten:tenant_count_active | Active tenant count | Count(Tenant where status=active) |
| MET:fin:mrr | Monthly recurring revenue | Sum(mrr) |
| MET:fin:churn_risk_avg | Avg churn risk | Avg(churnRiskScore) |


---
← **Back:** [Documentation Naming Conventions](96_Naming_Conventions)
↑ **Up:** [Home](Home)
→ **Next:** [Tenant Workspace Portal Sitemap](97_Portal_TW_Sitemap)
