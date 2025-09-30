# Security & Privacy Controls

> **Status:** Active
> **Owner:** Security Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Control Area | Implementation |
|--------------|----------------|
| AuthN | OIDC provider integration |
| AuthZ | RBAC claims & policy enforcement |
| Encryption | Envelope encryption (key per tenant) |
| PII Minimization | Hashing (salted) for user identifiers |
| Rate Limiting | Per-tenant API & mutation cost |
| Audit Logging | Structured event stream |
| Compliance | GDPR/LGPD alignment; SOC2 roadmap |

Data classification matrix forthcoming (ties to [Retention Policies](retention_policies.md)).


---
← **Back:** [70_Security_Threat_Model](70_Security_Threat_Model)
↑ **Up:** [Home](Home)
→ **Next:** [72_Secure_Config_and_Secrets](72_Secure_Config_and_Secrets)
