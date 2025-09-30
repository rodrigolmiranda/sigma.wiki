# 73_Error_Catalogue

> **Status:** Draft
> **Owner:** Engineering
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Centralizes user-facing and API error codes with i18n message keys, HTTP status mappings, and retry guidance.

## Error Code Pattern

Format: `ERR:<AREA>:<CODE>`
- AREA: Functional area (AUTH, VAL, BIZ, RATE, LIMIT, INT, SYS)
- CODE: 4-digit numeric code

## Error Registry

### Authentication & Authorization (AUTH)

| ERR ID | Title | User Message (i18n key) | HTTP | Retry? | Owner | References |
|--------|-------|-------------------------|------|--------|-------|------------|
| ERR:AUTH:0001 | Invalid credentials | TXT:ERR:AUTH:0001.message | 401 | No | IAM | ACT:GA:01.1:01; FR-101 |
| ERR:AUTH:0002 | Expired token | TXT:ERR:AUTH:0002.message | 401 | Yes | IAM | All API actions |
| ERR:AUTH:0003 | Insufficient permissions | TXT:ERR:AUTH:0003.message | 403 | No | IAM | RBAC-protected actions |
| ERR:AUTH:0004 | Account suspended | TXT:ERR:AUTH:0004.message | 403 | No | IAM | Tenant status check |

### Validation (VAL)

| ERR ID | Title | User Message (i18n key) | HTTP | Retry? | Owner | References |
|--------|-------|-------------------------|------|--------|-------|------------|
| ERR:VAL:0010 | Invalid tenant data | TXT:ERR:VAL:0010.message | 400 | No | API | ACT:GA:01.1:01 |
| ERR:VAL:0011 | Duplicate tenant name | TXT:ERR:VAL:0011.message | 409 | No | API | ACT:GA:01.1:01 |
| ERR:VAL:0020 | Invalid plan configuration | TXT:ERR:VAL:0020.message | 400 | No | API | ACT:GA:02.1:01 |
| ERR:VAL:0021 | Duplicate plan name | TXT:ERR:VAL:0021.message | 409 | No | API | ACT:GA:02.1:01 |
| ERR:VAL:0030 | Invalid poll options | TXT:ERR:VAL:0030.message | 400 | No | API | ACT:TW:02.2:01 |
| ERR:VAL:0031 | Poll question too long | TXT:ERR:VAL:0031.message | 400 | No | API | ACT:TW:02.2:01 |

### Business Logic (BIZ)

| ERR ID | Title | User Message (i18n key) | HTTP | Retry? | Owner | References |
|--------|-------|-------------------------|------|--------|-------|------------|
| ERR:BIZ:0001 | Cannot archive active plan | TXT:ERR:BIZ:0001.message | 409 | No | Billing | ACT:GA:02.1:03 |
| ERR:BIZ:0002 | Tenant has active subscriptions | TXT:ERR:BIZ:0002.message | 409 | No | Billing | ACT:GA:01.1:03 |
| ERR:BIZ:0003 | Poll already closed | TXT:ERR:BIZ:0003.message | 409 | No | Polls | ACT:TW:02.1:02 |
| ERR:BIZ:0004 | Guardian flag already resolved | TXT:ERR:BIZ:0004.message | 409 | No | Guardian | Guardian actions |

### Rate Limiting (RATE)

| ERR ID | Title | User Message (i18n key) | HTTP | Retry? | Owner | References |
|--------|-------|-------------------------|------|--------|-------|------------|
| ERR:RATE:0200 | API rate limit exceeded | TXT:ERR:RATE:0200.message | 429 | Yes (backoff) | Platform | All API endpoints |
| ERR:RATE:0201 | GraphQL complexity exceeded | TXT:ERR:RATE:0201.message | 429 | No | API | GraphQL queries |
| ERR:RATE:0202 | Broadcast rate limit | TXT:ERR:RATE:0202.message | 429 | Yes (backoff) | Broadcast | Broadcast actions |

### Limits & Quotas (LIMIT)

| ERR ID | Title | User Message (i18n key) | HTTP | Retry? | Owner | References |
|--------|-------|-------------------------|------|--------|-------|------------|
| ERR:LIMIT:0001 | Max active polls exceeded | TXT:ERR:LIMIT:0001.message | 409 | No | Polls | ACT:TW:02.1:01 |
| ERR:LIMIT:0002 | Storage quota exceeded | TXT:ERR:LIMIT:0002.message | 507 | No | Platform | Upload actions |
| ERR:LIMIT:0003 | Max users exceeded | TXT:ERR:LIMIT:0003.message | 409 | No | IAM | User creation |

### Integration (INT)

| ERR ID | Title | User Message (i18n key) | HTTP | Retry? | Owner | References |
|--------|-------|-------------------------|------|--------|-------|------------|
| ERR:INT:0300 | Slack API unavailable | TXT:ERR:INT:0300.message | 503 | Yes | Connectors | Slack connector |
| ERR:INT:0301 | Discord API error | TXT:ERR:INT:0301.message | 503 | Yes | Connectors | Discord connector |
| ERR:INT:0302 | Webhook delivery failed | TXT:ERR:INT:0302.message | 503 | Yes | Platform | Webhook system |

### System (SYS)

| ERR ID | Title | User Message (i18n key) | HTTP | Retry? | Owner | References |
|--------|-------|-------------------------|------|--------|-------|------------|
| ERR:SYS:0500 | Internal server error | TXT:ERR:SYS:0500.message | 500 | Yes | Platform | Catch-all |
| ERR:SYS:0501 | Database connection failed | TXT:ERR:SYS:0501.message | 503 | Yes | Platform | Data layer |
| ERR:SYS:0502 | Queue service unavailable | TXT:ERR:SYS:0502.message | 503 | Yes | Platform | Message queue |
| ERR:SYS:0503 | Service timeout | TXT:ERR:SYS:0503.message | 504 | Yes | Platform | Long operations |

## i18n Message Templates

Example message format (to be added to `94_Dictionary_Index.md`):

```json
{
  "TXT:ERR:AUTH:0001.message": {
    "en": "Invalid username or password. Please try again.",
    "es": "Usuario o contraseña inválidos. Por favor, inténtelo de nuevo.",
    "pt": "Nome de usuário ou senha inválidos. Por favor, tente novamente."
  },
  "TXT:ERR:RATE:0200.message": {
    "en": "Too many requests. Please wait {retryAfter} seconds before trying again.",
    "es": "Demasiadas solicitudes. Espere {retryAfter} segundos antes de intentarlo de nuevo.",
    "pt": "Muitas solicitações. Aguarde {retryAfter} segundos antes de tentar novamente."
  }
}
```

## Error Response Format

```json
{
  "error": {
    "code": "ERR:AUTH:0001",
    "message": "Invalid username or password. Please try again.",
    "timestamp": "2025-09-29T10:30:00Z",
    "traceId": "abc-123-def",
    "details": {}
  }
}
```

## Retry Guidance

| Retry Strategy | HTTP Codes | Backoff | Max Attempts |
|----------------|------------|---------|--------------|
| No retry | 400, 401, 403, 404, 409 | N/A | 0 |
| Exponential backoff | 429, 503 | 2^n seconds | 3 |
| Linear backoff | 502, 504 | 5 seconds | 3 |
| Immediate retry | 500 (once only) | 0 | 1 |

## Cross-References

- [Traceability Matrix](91_Traceability_Matrix) — Action→Error mappings
- [Dictionary Index](94_Dictionary_Index) — i18n message keys
- [API Schema Evolution](api_schema_evolution) — Error schema versioning
- [Incident Response](incident_response) — Error escalation


---
← **Back:** [72_Secure_Config_and_Secrets](72_Secure_Config_and_Secrets)
↑ **Up:** [Home](Home)
→ **Next:** [Tenant Workspace Page: Safety Analytics](74_TW_Safety_Analytics)
