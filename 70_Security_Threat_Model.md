# 70_Security_Threat_Model

> **Status:** Active
> **Owner:** Security Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

STRIDE-based threat model for critical data flows and system components, identifying threats and mitigations.

## System Overview

```mermaid
graph TB
    subgraph "External Actors"
        USER[Users]
        ATTACKER[Attacker]
        PLATFORM[Chat Platforms]
    end

    subgraph "Trust Boundary"
        subgraph "SIGMA Platform"
            API[API Gateway]
            AUTH[Auth Service]
            APP[Application]
            DB[(Database)]
            QUEUE[Message Queue]
        end
    end

    USER -->|HTTPS| API
    ATTACKER -.->|Threats| API
    PLATFORM -->|Webhooks| API

    API --> AUTH
    API --> APP
    APP --> DB
    APP --> QUEUE
```

## STRIDE Analysis

### Spoofing Identity

| Threat ID | Component | Threat | Impact | Likelihood | Risk | Mitigation |
|-----------|-----------|--------|--------|------------|------|------------|
| T-001 | API Gateway | Forged JWT tokens | High | Medium | High | JWT signature validation, token expiry |
| T-002 | Webhooks | Fake platform webhooks | Medium | Medium | Medium | HMAC signature verification |
| T-003 | User Auth | Account takeover | High | Low | Medium | MFA, account lockout |
| T-004 | Service-to-service | Impersonation | High | Low | Medium | Mutual TLS, managed identities |

### Tampering with Data

| Threat ID | Component | Threat | Impact | Likelihood | Risk | Mitigation |
|-----------|-----------|--------|--------|------------|------|------------|
| T-005 | Database | Direct DB modification | Critical | Low | Medium | Row-level security, audit logs |
| T-006 | Message Queue | Message manipulation | High | Low | Medium | Message signing, encryption |
| T-007 | API requests | Parameter tampering | Medium | High | High | Input validation, parameterized queries |
| T-008 | File uploads | Malicious files | High | Medium | High | File type validation, sandboxing |

### Repudiation

| Threat ID | Component | Threat | Impact | Likelihood | Risk | Mitigation |
|-----------|-----------|--------|--------|------------|------|------------|
| T-009 | User actions | Denying actions | Medium | Medium | Medium | Comprehensive audit logging |
| T-010 | Admin actions | Unauthorized changes | High | Low | Medium | Immutable audit trail |
| T-011 | Financial transactions | Payment disputes | High | Low | Medium | Transaction logs, receipts |

### Information Disclosure

| Threat ID | Component | Threat | Impact | Likelihood | Risk | Mitigation |
|-----------|-----------|--------|--------|------------|------|------------|
| T-012 | API responses | Data leakage | High | Medium | High | Field-level permissions, data masking |
| T-013 | Error messages | Stack trace exposure | Medium | High | High | Generic error messages, logging |
| T-014 | Database | SQL injection | Critical | Medium | Critical | Parameterized queries, WAF |
| T-015 | Logs | PII in logs | High | Medium | High | Log sanitization, encryption |

### Denial of Service

| Threat ID | Component | Threat | Impact | Likelihood | Risk | Mitigation |
|-----------|-----------|--------|--------|------------|------|------------|
| T-016 | API | Rate limit abuse | High | High | High | Rate limiting, DDoS protection |
| T-017 | Database | Resource exhaustion | High | Medium | High | Query timeouts, connection limits |
| T-018 | Message Queue | Queue flooding | Medium | Medium | Medium | Queue size limits, dead letter queue |
| T-019 | GraphQL | Complexity attacks | High | Medium | High | Query depth limits, cost analysis |

### Elevation of Privilege

| Threat ID | Component | Threat | Impact | Likelihood | Risk | Mitigation |
|-----------|-----------|--------|--------|------------|------|------------|
| T-020 | RBAC | Privilege escalation | Critical | Low | Medium | Principle of least privilege |
| T-021 | JWT claims | Claim manipulation | High | Low | Medium | Signed tokens, claim validation |
| T-022 | Multi-tenancy | Cross-tenant access | Critical | Low | Medium | Tenant isolation, RLS |
| T-023 | Admin functions | Unauthorized admin access | Critical | Low | Medium | Separate admin portal, MFA |

## Critical Data Flows

### User Authentication Flow

```mermaid
sequenceDiagram
    participant User
    participant API
    participant Auth
    participant IDP

    User->>API: Login request
    API->>Auth: Validate credentials
    Auth->>IDP: OIDC flow
    IDP-->>Auth: ID token
    Auth-->>API: JWT token
    API-->>User: Access token

    Note over User,IDP: Threats: T-001, T-003, T-021
```

### Message Ingestion Flow

```mermaid
sequenceDiagram
    participant Platform
    participant Webhook
    participant Queue
    participant Worker
    participant DB

    Platform->>Webhook: Send message
    Webhook->>Webhook: Verify signature
    Webhook->>Queue: Queue message
    Worker->>Queue: Process message
    Worker->>DB: Store normalized

    Note over Platform,DB: Threats: T-002, T-006, T-007
```

## Attack Vectors

### External Attack Vectors

| Vector | Entry Point | Target | Mitigation |
|--------|-------------|--------|------------|
| Public API | GraphQL endpoint | Data theft | WAF, rate limiting |
| Webhooks | Platform callbacks | Data injection | Signature verification |
| Authentication | Login endpoints | Account takeover | MFA, monitoring |
| File uploads | Import endpoints | Code execution | Validation, sandboxing |

### Internal Attack Vectors

| Vector | Entry Point | Target | Mitigation |
|--------|-------------|--------|------------|
| Malicious insider | Admin access | Data exfiltration | Audit logs, DLP |
| Compromised service | Service accounts | Lateral movement | Network segmentation |
| Supply chain | Dependencies | Code injection | Dependency scanning |

## Security Controls

### Preventive Controls

| Control | Implementation | Coverage | Effectiveness |
|---------|---------------|----------|--------------|
| WAF | Azure Application Gateway | All public endpoints | High |
| Input validation | Application layer | All inputs | High |
| Encryption | TLS 1.2+, AES-256 | All data | High |
| Access control | RBAC, JWT | All resources | High |

### Detective Controls

| Control | Implementation | Coverage | Effectiveness |
|---------|---------------|----------|--------------|
| Audit logging | Azure Monitor | All actions | High |
| Anomaly detection | Azure Sentinel | Network, behavior | Medium |
| Vulnerability scanning | SonarQube, OWASP | Code, dependencies | High |
| SIEM | Azure Sentinel | All logs | Medium |

### Corrective Controls

| Control | Implementation | Recovery Time | Effectiveness |
|---------|---------------|---------------|--------------|
| Incident response | Playbooks | < 1 hour | High |
| Backup/restore | Azure Backup | < 4 hours | High |
| Rollback | Blue-green deployment | < 5 minutes | High |
| Account recovery | Self-service + support | < 30 minutes | Medium |

## Risk Matrix

```
    Impact →
    ↓ Likelihood    Low         Medium      High        Critical

    High            Medium      High        Critical    Critical
    Medium          Low         Medium      High        Critical
    Low             Low         Low         Medium      High
    Very Low        Low         Low         Low         Medium
```

## Compliance Mapping

| Requirement | Source | Implementation | Evidence |
|-------------|--------|----------------|----------|
| Encryption at rest | GDPR, SOC2 | Azure encryption | Audit report |
| Access logging | SOC2, ISO 27001 | Azure Monitor | Log retention |
| Data minimization | GDPR | PII masking | Data classification |
| Incident response | ISO 27001 | IR playbooks | Incident reports |

## Security Testing

| Test Type | Frequency | Tools | Last Run |
|-----------|-----------|-------|----------|
| Penetration testing | Annual | External vendor | 2024-09-01 |
| Vulnerability scanning | Weekly | OWASP ZAP | Weekly |
| Dependency scanning | Daily | Dependabot | Daily |
| Security review | Per release | Manual + tools | Ongoing |

## Cross-References

- [Security Controls](71_Security_Controls_and_Standards) — Control implementation
- [Incident Response](86_Oncall_Escalation) — Response procedures
- [Data Classification](61_Data_Classification) — Data sensitivity
- [RBAC Model](93_RBAC_Access_Model) — Access control


---
← **Back:** [RFC Template](69_RFC_Template)
↑ **Up:** [Home](Home)
→ **Next:** [Security & Privacy Controls](71_Security_Controls_and_Standards)
