# 30_Requirements_FR_and_NFR

> **Status:** Draft
> **Owner:** Product / Engineering
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Functional Requirements (FR)

### Platform Core (FR-001 to FR-020)

| ID | Requirement | Priority | Acceptance Criteria | Test ID |
|----|-------------|----------|-------------------|---------|
| FR-001 | System SHALL support multi-tenant isolation | P0 | Each tenant data completely isolated | TEST:int:platform:tenant-isolation |
| FR-002 | System SHALL integrate with Slack via webhook | P0 | Messages ingested < 2s from webhook | TEST:int:connectors:slack-webhook |
| FR-003 | System SHALL integrate with Discord via bot | P0 | Bot connects and receives events | TEST:int:connectors:discord-bot |
| FR-004 | System SHALL integrate with Telegram via bot | P0 | Bot processes updates via long polling | TEST:int:connectors:telegram-bot |
| FR-005 | System SHALL normalize messages across platforms | P0 | Common schema for all messages | TEST:unit:normalize:message-schema |

### Authentication & Authorization (FR-021 to FR-030)

| ID | Requirement | Priority | Acceptance Criteria | Test ID |
|----|-------------|----------|-------------------|---------|
| FR-021 | System SHALL authenticate users via OIDC | P0 | Support Google, Microsoft, GitHub | TEST:e2e:auth:oidc-flow |
| FR-022 | System SHALL enforce RBAC at API level | P0 | All GraphQL mutations check permissions | TEST:int:auth:rbac-enforcement |
| FR-023 | System SHALL support 5 role types | P0 | Owner, Admin, Moderator, Analyst, Viewer | TEST:unit:auth:role-types |
| FR-024 | System SHALL audit all permission changes | P0 | Audit log captures actor, action, timestamp | TEST:int:audit:permission-changes |

### Polls Module (FR-031 to FR-040)

| ID | Requirement | Priority | Acceptance Criteria | Test ID |
|----|-------------|----------|-------------------|---------|
| FR-031 | Users SHALL create polls with 2-10 options | P0 | Validation enforces limits | TEST:e2e:TW:02.2:create-poll |
| FR-032 | System SHALL distribute polls to selected platforms | P0 | Poll appears on all selected channels | TEST:int:poll:multi-platform |
| FR-033 | System SHALL aggregate votes in real-time | P0 | Vote counts update < 1s | TEST:perf:poll:vote-aggregation |
| FR-034 | System SHALL prevent duplicate voting | P0 | One vote per user per poll | TEST:unit:poll:duplicate-prevention |
| FR-035 | System SHALL calculate engagement rate | P1 | (Unique voters / Eligible members) | TEST:unit:poll:engagement-calc |

### Guardian Module (FR-041 to FR-050)

| ID | Requirement | Priority | Acceptance Criteria | Test ID |
|----|-------------|----------|-------------------|---------|
| FR-041 | System SHALL flag content matching rules | P0 | Rule engine processes in < 500ms | TEST:perf:guardian:rule-engine |
| FR-042 | Moderators SHALL triage flagged content | P0 | Queue shows context and actions | TEST:e2e:TW:03.1:triage-flag |
| FR-043 | System SHALL track mean triage time | P0 | Time from flag to resolution | TEST:unit:guardian:triage-metrics |
| FR-044 | System SHALL support regex and keyword rules | P0 | Both rule types evaluate correctly | TEST:unit:guardian:rule-types |
| FR-045 | System SHALL redact PII in flags | P0 | Email, phone, SSN masked | TEST:unit:guardian:pii-masking |

### Analytics (FR-051 to FR-060)

| ID | Requirement | Priority | Acceptance Criteria | Test ID |
|----|-------------|----------|-------------------|---------|
| FR-051 | System SHALL provide engagement dashboard | P0 | KPIs update hourly | TEST:e2e:TW:01.1:dashboard |
| FR-052 | System SHALL track message volume by platform | P0 | Accurate counts per platform | TEST:int:analytics:message-counts |
| FR-053 | System SHALL export data as CSV/JSON | P1 | Export completes < 30s for 100k rows | TEST:perf:export:large-dataset |
| FR-054 | System SHALL provide cohort comparisons | P2 | Compare metrics between groups | TEST:e2e:TW:07.3:cohort-compare |

## Non-Functional Requirements (NFR)

### Performance (NFR-001 to NFR-010)

| ID | Requirement | Metric | Target | Current | Test ID |
|----|-------------|--------|--------|---------|---------|
| NFR-001 | API response time | p95 latency | < 500ms | 320ms | TEST:perf:api:latency |
| NFR-002 | Message ingestion | Throughput | > 1000 msg/s | 950 msg/s | TEST:perf:ingest:throughput |
| NFR-003 | Dashboard load time | Time to interactive | < 3s | 2.1s | TEST:perf:ui:dashboard-load |
| NFR-004 | GraphQL query depth | Max depth | ≤ 5 levels | Enforced | TEST:unit:graphql:depth |
| NFR-005 | Concurrent users | Per tenant | > 100 | Tested: 150 | TEST:load:concurrent-users |

### Reliability (NFR-011 to NFR-020)

| ID | Requirement | Metric | Target | Current | Test ID |
|----|-------------|--------|--------|---------|---------|
| NFR-011 | Platform availability | Uptime | > 99.9% | 99.95% | Monitor: uptime |
| NFR-012 | Data durability | Data loss | 0% | 0% | TEST:res:backup:recovery |
| NFR-013 | Queue reliability | Message loss | < 0.01% | 0% | TEST:res:queue:reliability |
| NFR-014 | Failover time | RTO | < 5 min | 3 min | TEST:res:failover:timing |
| NFR-015 | Backup frequency | RPO | < 1 hour | 30 min | Monitor: backup |

### Security (NFR-021 to NFR-030)

| ID | Requirement | Control | Implementation | Test ID |
|----|-------------|---------|----------------|---------|
| NFR-021 | Encryption at rest | AES-256 | Azure Storage encryption | TEST:sec:encryption:at-rest |
| NFR-022 | Encryption in transit | TLS 1.2+ | All endpoints HTTPS | TEST:sec:encryption:transit |
| NFR-023 | Authentication | OIDC/OAuth2 | Standard providers | TEST:sec:auth:providers |
| NFR-024 | Authorization | RBAC | Claims-based | TEST:sec:auth:rbac |
| NFR-025 | Rate limiting | Per tenant | 1000 req/min | TEST:sec:rate:limits |
| NFR-026 | Input validation | All inputs | Sanitized and validated | TEST:sec:input:validation |

### Scalability (NFR-031 to NFR-040)

| ID | Requirement | Dimension | Target | Architecture | Test ID |
|----|-------------|-----------|--------|--------------|---------|
| NFR-031 | Tenant scaling | Max tenants | 1000 | Multi-tenant DB | TEST:scale:tenants |
| NFR-032 | Message scaling | Messages/day | 10M | Queue + workers | TEST:scale:messages |
| NFR-033 | User scaling | Users/tenant | 10,000 | Pagination, caching | TEST:scale:users |
| NFR-034 | Storage scaling | Data growth | 1TB/year | Blob storage | Monitored |
| NFR-035 | Horizontal scaling | Worker nodes | Auto-scale 1-10 | Azure Functions | TEST:scale:workers |

### Usability (NFR-041 to NFR-050)

| ID | Requirement | Metric | Target | Test Method |
|----|-------------|--------|--------|-------------|
| NFR-041 | Onboarding time | Time to first value | < 10 min | User testing |
| NFR-042 | Error messages | Clarity | Actionable | Review process |
| NFR-043 | Mobile responsiveness | Viewport support | 320px-4K | TEST:ui:responsive |
| NFR-044 | Accessibility | WCAG compliance | Level AA | TEST:ui:accessibility |
| NFR-045 | Browser support | Coverage | Chrome, Firefox, Safari, Edge | TEST:ui:browsers |

### Compliance (NFR-051 to NFR-060)

| ID | Requirement | Standard | Status | Evidence |
|----|-------------|----------|--------|----------|
| NFR-051 | Data privacy | GDPR Article 17 | Compliant | Deletion API |
| NFR-052 | Data residency | AU/BR/US regions | Planned | Azure regions |
| NFR-053 | Audit logging | SOC2 Type II | In progress | Audit system |
| NFR-054 | Data retention | Configurable | Implemented | Retention policies |
| NFR-055 | PII handling | Minimization | Implemented | Hashing, masking |

## Requirement Traceability

### FR to Module Mapping

| Module | Requirements | Primary Persona |
|--------|--------------|-----------------|
| Connectors | FR-002 to FR-005 | Community Manager |
| Polls | FR-031 to FR-035 | Community Manager |
| Guardian | FR-041 to FR-045 | Moderator |
| Analytics | FR-051 to FR-054 | Analyst |
| Auth | FR-021 to FR-024 | IT Admin |

### NFR Priority Matrix

| Category | P0 (Critical) | P1 (Important) | P2 (Nice to Have) |
|----------|---------------|----------------|-------------------|
| Performance | API latency, Ingestion | Dashboard load | Animations |
| Security | Encryption, Auth | Rate limiting | Advanced threat detection |
| Scalability | Tenant isolation | Auto-scaling | Geo-distribution |
| Compliance | GDPR, Audit logs | SOC2 | ISO 27001 |

## Cross-References

- [Testing Strategy](90_Testing_Strategy) — Test approach
- [Traceability Matrix](91_Traceability_Matrix) — Test mapping
- [Error Catalogue](73_Error_Catalogue) — Error conditions
- [Portal Sitemaps](97_Portal_GA_Sitemap) — Implementation



---
← **Back:** [Global Admin Page: Incidents](30_GA_Incidents)
↑ **Up:** [Home](Home)
→ **Next:** [Global Admin Page: Global Settings](31_GA_Global_Settings)
