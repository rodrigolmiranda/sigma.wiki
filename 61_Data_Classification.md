# 61_Data_Classification

> **Status:** Active
> **Owner:** Security / Compliance
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Defines data classification levels, PII identification, masking rules, and privacy controls for all data processed by the platform.

## Classification Levels

| Level | Description | Examples | Protection Requirements |
|-------|-------------|----------|------------------------|
| **Public** | Non-sensitive, publishable | Plan names, features | None |
| **Internal** | Operational, not for external sharing | Workflow IDs, metrics | Access control |
| **Confidential** | Business-sensitive | Revenue, financials | Encryption, audit |
| **Restricted** | PII, sensitive personal data | Email, names, IPs | Encryption, masking, audit |
| **Secret** | Credentials, keys | API keys, passwords | Never stored in plain text |

## PII Inventory

### User Identity

| Field | Classification | Storage | Masking Rule | Retention |
|-------|---------------|---------|--------------|-----------|
| user_email | Restricted | Hashed | Show domain only | 365 days |
| user_name | Restricted | Encrypted | First letter + *** | 365 days |
| user_id | Internal | Plain | No masking | Permanent |
| ip_address | Restricted | Hashed | Show first octets | 90 days |
| phone_number | Restricted | Not stored | N/A | N/A |
| social_id | Restricted | Hashed | Never displayed | 365 days |

### Message Content

| Field | Classification | Storage | Masking Rule | Retention |
|-------|---------------|---------|--------------|-----------|
| message_text | Confidential | Encrypted | Redact PII patterns | 90 days |
| author_id | Internal | Plain | No masking | 90 days |
| author_name | Restricted | Hashed | First letter + *** | 90 days |
| attachments | Confidential | Blob storage | Link only | 30 days |
| platform_id | Internal | Plain | No masking | 90 days |

### Financial Data

| Field | Classification | Storage | Masking Rule | Retention |
|-------|---------------|---------|--------------|-----------|
| credit_card | Secret | Never stored | N/A | N/A |
| billing_email | Restricted | Encrypted | Show domain | 7 years |
| invoice_amount | Confidential | Encrypted | No masking | 7 years |
| payment_method | Confidential | Encrypted | Type only | 7 years |

### Analytics Data

| Field | Classification | Storage | Masking Rule | Retention |
|-------|---------------|---------|--------------|-----------|
| tenant_id | Internal | Plain | No masking | Permanent |
| engagement_metrics | Internal | Plain | No masking | 365 days |
| poll_votes | Internal | Aggregated | No individual data | 365 days |
| usage_stats | Internal | Aggregated | No masking | 365 days |

## PII Detection Patterns

### Automated Detection

| Pattern | Regex | Action | False Positive Rate |
|---------|-------|--------|-------------------|
| Email | `[\w.-]+@[\w.-]+\.\w+` | Hash | < 1% |
| Phone | `\+?\d{1,3}[-.\s]?\(?\d{1,4}\)?[-.\s]?\d{1,4}[-.\s]?\d{1,9}` | Remove | 5% |
| SSN | `\d{3}-\d{2}-\d{4}` | Remove | < 1% |
| Credit Card | `\d{4}[\s-]?\d{4}[\s-]?\d{4}[\s-]?\d{4}` | Remove | < 1% |
| IP Address | `\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}` | Hash | 2% |

### Masking Rules

```javascript
// Example masking implementation
{
  email: (value) => value.split('@')[1] ? `***@${value.split('@')[1]}` : '***',
  name: (value) => value[0] + '***',
  phone: (value) => 'REDACTED',
  ip: (value) => value.split('.').slice(0, 2).join('.') + '.*.*'
}
```

## Data Handling Requirements

### By Classification Level

| Level | Encryption | Access Logging | Export Control | Backup |
|-------|------------|----------------|----------------|--------|
| Public | Optional | No | Allowed | Yes |
| Internal | At rest | No | Restricted | Yes |
| Confidential | At rest + transit | Yes | Approval needed | Yes |
| Restricted | Always | Always | Audit required | Yes |
| Secret | Never plain text | Always | Never | No |

### Cross-Border Transfer

| Data Type | EU → US | US → EU | Other Regions | Requirements |
|-----------|---------|---------|---------------|--------------|
| Public | Allowed | Allowed | Allowed | None |
| Internal | Allowed | Allowed | Case-by-case | DPA |
| Confidential | DPA required | DPA required | Prohibited | DPA + audit |
| Restricted | SCCs required | SCCs required | Prohibited | SCCs + DPA |

## Privacy Controls

### User Rights (GDPR/LGPD)

| Right | Implementation | API Endpoint | SLA |
|-------|---------------|--------------|-----|
| Access | Export user data | GET /privacy/export | 30 days |
| Rectification | Update user data | PUT /privacy/update | 48 hours |
| Erasure | Delete user data | DELETE /privacy/erase | 30 days |
| Portability | JSON export | GET /privacy/portable | 30 days |
| Restriction | Freeze processing | POST /privacy/restrict | 48 hours |

### Consent Management

| Purpose | Required | Default | Withdrawal Impact |
|---------|----------|---------|-------------------|
| Service delivery | No (legitimate interest) | Granted | N/A |
| Analytics | Yes | Opt-in | Anonymized only |
| Marketing | Yes | Opt-out | No marketing |
| Third-party sharing | Yes | Opt-out | No sharing |

## Breach Response

### Severity Levels

| Level | Data Types | Response Time | Notification |
|-------|------------|---------------|--------------|
| Critical | Restricted/Secret exposed | 1 hour | Immediate |
| High | Confidential exposed | 4 hours | 24 hours |
| Medium | Internal exposed | 24 hours | 72 hours |
| Low | Public data integrity | 72 hours | As needed |

### Response Actions

1. **Contain:** Isolate affected systems
2. **Assess:** Determine scope and impact
3. **Notify:** Inform authorities and users per requirements
4. **Remediate:** Fix vulnerability
5. **Document:** Create incident report

## Compliance Mappings

| Regulation | Applicable | Requirements Met | Gaps |
|------------|------------|------------------|------|
| GDPR | Yes | 90% | Consent UI |
| LGPD | Yes | 85% | Portuguese translations |
| CCPA | Future | 70% | Do not sell |
| PIPEDA | Future | 60% | Canadian residency |
| APP | Yes | 80% | Breach notification |

## Cross-References

- [Security Controls](71_Security_Controls_and_Standards) — Security implementation
- [Data Retention](63_Data_Retention_and_Erasure) — Retention policies
- [RBAC Model](93_RBAC_Access_Model) — Access controls
- [Error Catalogue](73_Error_Catalogue) — Privacy error codes


---
← **Back:** [ER Diagram (Logical)](60_Data_Logical_Model)
↑ **Up:** [Home](Home)
→ **Next:** [62_Integrations_Catalogue](62_Integrations_Catalogue)
