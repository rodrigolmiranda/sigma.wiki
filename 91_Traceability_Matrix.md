# 91_Traceability_Matrix

> **Status:** Draft
> **Owner:** Architecture / QA
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Maps critical chains: **Action → Event → Workflow → Aggregate → Metric → Test**, plus **Action → Error** and **Action → Test** for audit and coverage verification.

## Traceability Chains

### Action → Event → Workflow

| Action ID | Action | Event Emitted | Workflow | Evidence |
|-----------|--------|---------------|----------|----------|
| ACT:GA:01.1:01 | Create Tenant | EVT:tenant.created | WF:tenant-onboard | [Sequence](44_Architecture_Runtime_Sequences#wf-tenant-onboard) |
| ACT:GA:01.1:03 | Suspend Tenant | EVT:tenant.suspended | WF:tenant-status-change | [Sequence](44_Architecture_Runtime_Sequences#wf-tenant-status-change) |
| ACT:GA:01.1:04 | Resume Tenant | EVT:tenant.resumed | WF:tenant-status-change | [Sequence](44_Architecture_Runtime_Sequences#wf-tenant-status-change) |
| ACT:GA:02.1:01 | Create Plan | EVT:plan.created | WF:plan-create | [Page Spec](ga_pg_02_1_plans_catalog#workflow-diagram) |
| ACT:GA:02.1:02 | Update Plan | EVT:plan.updated | WF:plan-update | Pending |
| ACT:GA:02.1:03 | Archive Plan | EVT:plan.archived | WF:plan-archive | Pending |
| ACT:TW:02.1:01 | Create Poll | EVT:poll.created | WF:poll-create | [Event Catalog](event_catalog#poll-created) |
| ACT:TW:02.1:02 | Close Poll | EVT:poll.closed | WF:poll-close | Pending |
| ACT:TW:02.2:01 | Submit Poll | EVT:poll.created | WF:poll-create | [Poll Create Page](portal_tenant_workspace_sitemap#poll-create) |

### Workflow → Aggregate → Metric

| Workflow | Aggregate Modified | Metric Updated | Evidence |
|----------|-------------------|----------------|----------|
| WF:tenant-onboard | AGG:Tenant | MET:ten:tenant_count_active | [Dashboard](ga_pg_05_1_health_dashboard) |
| WF:tenant-status-change | AGG:Tenant | MET:ten:tenant_count_active | Metrics service |
| WF:plan-create | AGG:Plan | MET:fin:plan_count | Revenue service |
| WF:poll-create | AGG:Poll | MET:poll:polls_active | Analytics pipeline |
| WF:poll-close | AGG:Poll | MET:poll:engagement_rate | [Poll Analytics](tw_pg_02_3_poll_analytics) |
| WF:guardian-flag | AGG:GuardianViolation | MET:guardian:open_flags | Guardian service |

### Action → Test

| Action ID | Action | Test ID | Test Type | Status |
|-----------|--------|---------|-----------|--------|
| ACT:GA:01.1:01 | Create Tenant | TEST:e2e:GA:01.1:create-tenant | E2E | Implemented |
| ACT:GA:01.1:03 | Suspend Tenant | TEST:e2e:GA:01.1:suspend-tenant | E2E | Implemented |
| ACT:GA:01.1:04 | Resume Tenant | TEST:e2e:GA:01.1:resume-tenant | E2E | Implemented |
| ACT:GA:02.1:01 | Create Plan | TEST:e2e:GA:02.1:create-plan | E2E | Implemented |
| ACT:GA:02.1:02 | Update Plan | TEST:e2e:GA:02.1:update-plan | E2E | Implemented |
| ACT:GA:02.1:03 | Archive Plan | TEST:e2e:GA:02.1:archive-plan | E2E | Implemented |
| ACT:TW:02.1:01 | Create Poll | TEST:e2e:TW:02.1:create-poll | E2E | Implemented |
| ACT:TW:02.1:02 | Close Poll | TEST:e2e:TW:02.1:close-poll | E2E | Implemented |
| ACT:TW:02.2:01 | Submit Poll | TEST:contract:PollAPI:POST_/polls | Contract | Implemented |

### Action → Error

| Action ID | Action | Error Codes | Error Catalogue Entry |
|-----------|--------|-------------|----------------------|
| ACT:GA:01.1:01 | Create Tenant | ERR:AUTH:0001, ERR:VAL:0010 | [Missing - Create](73_Error_Catalogue) |
| ACT:GA:02.1:01 | Create Plan | ERR:VAL:0020 | [Missing - Create](73_Error_Catalogue) |
| ACT:GA:02.1:03 | Archive Plan | ERR:BIZ:0001 | [Missing - Create](73_Error_Catalogue) |
| ACT:TW:02.1:01 | Create Poll | ERR:LIMIT:0001 | [Missing - Create](73_Error_Catalogue) |

### Event → Test

| Event | Test Coverage | Test ID | Evidence |
|-------|---------------|---------|----------|
| EVT:tenant.created | Contract | TEST:contract:TenantAPI:webhook | **Missing** |
| EVT:poll.created | Integration | TEST:int:poll:creation-flow | **Missing** |
| EVT:poll.vote.recorded | Unit | TEST:unit:poll:vote-handler | **Missing** |
| EVT:guardian.flag.raised | E2E | TEST:e2e:guardian:flag-flow | **Missing** |

## Coverage Gaps

### Critical Gaps (No Tests)
- **Tenant Management:** All tenant actions lack test coverage
- **Poll Creation:** No E2E tests for poll workflows
- **Guardian Module:** No test coverage for safety violations
- **Error Handling:** Error catalog not created

### Test Types Distribution
| Type | Expected | Actual | Gap |
|------|----------|--------|-----|
| Unit | 100+ | 0 documented | 100% |
| Integration | 50+ | 1 documented | 98% |
| Contract | 20+ | 0 documented | 100% |
| E2E | 30+ | 0 documented | 100% |

## Required Actions

1. **Create Error Catalogue** (`73_Error_Catalogue.md`) with all ERR: codes
2. **Assign TEST: IDs** to all actions in portal sitemaps
3. **Document existing tests** with proper TEST: ID format
4. **Create test specifications** for missing coverage
5. **Link test evidence** from CI/CD runs

## Cross-References

- [Portal Sitemaps](97_Portal_GA_Sitemap) — Action definitions
- [Event Catalog](57_Event_Catalog) — Event specifications
- [Testing Strategy](90_Testing_Strategy) — Test pyramid approach
- [Evidence Ledger](92_Evidence_Ledger) — Test execution records


---
← **Back:** [90_Testing_Strategy](90_Testing_Strategy)
↑ **Up:** [Home](Home)
→ **Next:** [92_Evidence_Ledger](92_Evidence_Ledger)
