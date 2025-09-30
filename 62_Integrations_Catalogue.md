# 62_Integrations_Catalogue

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Directory of all external system integrations with API specifications, authentication methods, and version tracking.

## Integration Registry

### Chat Platforms

| IF ID | System | Direction | Protocol | Auth | Spec | Status | Notes |
|-------|--------|-----------|----------|------|------|--------|-------|
| IF:SLACK:001 | Slack | Inbound | Webhook | HMAC signature | [Slack Events API v2](https://api.slack.com/events-api) | Active | Real-time events |
| IF:SLACK:002 | Slack | Outbound | REST API | OAuth 2.0 | [Slack Web API](https://api.slack.com/web) | Active | Post messages |
| IF:DISCORD:001 | Discord | Bidirectional | WebSocket | Bot token | [Discord Gateway v10](https://discord.com/developers/docs) | Active | Real-time bot |
| IF:TELEGRAM:001 | Telegram | Bidirectional | REST | Bot token | [Telegram Bot API v6](https://core.telegram.org/bots/api) | Active | Long polling |
| IF:YOUTUBE:001 | YouTube | Inbound | REST API | API key | [YouTube Data API v3](https://developers.google.com/youtube) | Phase 2 | Live chat |

### Authentication Providers

| IF ID | System | Direction | Protocol | Auth | Spec | Status | Notes |
|-------|--------|-----------|----------|------|------|--------|-------|
| IF:AUTH:001 | Google | Inbound | OIDC | OAuth 2.0 | [Google Identity](https://developers.google.com/identity) | Active | SSO |
| IF:AUTH:002 | Microsoft | Inbound | OIDC | OAuth 2.0 | [Microsoft Identity](https://docs.microsoft.com/azure/active-directory) | Active | SSO |
| IF:AUTH:003 | GitHub | Inbound | OAuth | OAuth 2.0 | [GitHub OAuth](https://docs.github.com/authentication) | Active | Developer SSO |

### AI/ML Services

| IF ID | System | Direction | Protocol | Auth | Spec | Status | Notes |
|-------|--------|-----------|----------|------|------|--------|-------|
| IF:AI:001 | OpenAI | Outbound | REST API | API key | [OpenAI API v1](https://platform.openai.com/docs) | Active | GPT-4, embeddings |
| IF:AI:002 | Azure OpenAI | Outbound | REST API | API key | [Azure OpenAI](https://docs.microsoft.com/azure/cognitive-services) | Future | Fallback |

### Payment Processing

| IF ID | System | Direction | Protocol | Auth | Spec | Status | Notes |
|-------|--------|-----------|----------|------|------|--------|-------|
| IF:PAY:001 | Stripe | Bidirectional | REST API | API key | [Stripe API v2023-10](https://stripe.com/docs/api) | Active | Subscriptions |
| IF:PAY:002 | Stripe | Inbound | Webhook | Webhook secret | [Stripe Webhooks](https://stripe.com/docs/webhooks) | Active | Payment events |

### Analytics & Monitoring

| IF ID | System | Direction | Protocol | Auth | Spec | Status | Notes |
|-------|--------|-----------|----------|------|------|--------|-------|
| IF:MON:001 | App Insights | Outbound | SDK | Instrumentation key | [App Insights](https://docs.microsoft.com/azure/azure-monitor) | Active | Telemetry |
| IF:MON:002 | Sentry | Outbound | SDK | DSN | [Sentry SDK](https://docs.sentry.io) | Active | Error tracking |

## API Specifications

### Internal APIs

| API | Version | Type | Spec Location | Documentation |
|-----|---------|------|---------------|---------------|
| GraphQL API | 1.0.0 | GraphQL | `/api/graphql/schema.graphql` | [GraphQL Playground](/graphql) |
| Webhook Receiver | 1.0.0 | REST | `/api/openapi/webhooks.json` | [Swagger UI](/swagger/webhooks) |
| Admin API | 1.0.0 | REST | `/api/openapi/admin.json` | [Swagger UI](/swagger/admin) |

### Event Specifications

| Event Bus | Version | Type | Spec Location | Schema Registry |
|-----------|---------|------|---------------|-----------------|
| Domain Events | 1.0.0 | AsyncAPI | `/events/asyncapi.yaml` | Azure Schema Registry |
| Integration Events | 1.0.0 | CloudEvents | `/events/cloudevents.json` | Azure Event Grid |

## Authentication Methods

### OAuth 2.0 Flows

| Provider | Flow Type | Scopes | Token Lifetime | Refresh |
|----------|-----------|--------|----------------|---------|
| Slack | OAuth 2.0 | `chat:write`, `channels:read` | 12 hours | Yes |
| Discord | Bot Token | N/A | Permanent | No |
| Google | Authorization Code | `openid`, `email`, `profile` | 1 hour | Yes |
| Stripe | API Key | Full access | Permanent | Manual |

### Webhook Security

| System | Verification Method | Header | Algorithm |
|--------|-------------------|---------|-----------|
| Slack | HMAC signature | `X-Slack-Signature` | HMAC-SHA256 |
| Stripe | Webhook signature | `Stripe-Signature` | HMAC-SHA256 |
| GitHub | HMAC signature | `X-Hub-Signature-256` | HMAC-SHA256 |

## Rate Limits

| System | Limit | Window | Retry After | Strategy |
|--------|-------|--------|-------------|----------|
| Slack | 1/second per method | Rolling | Header | Exponential backoff |
| Discord | 5/second global | Fixed | Header | Queue with delay |
| Telegram | 30/second | Rolling | Response | Batch requests |
| OpenAI | 3500 req/min | Fixed | Header | Circuit breaker |
| Stripe | 100/second | Rolling | Header | Retry with backoff |

## Integration Health

### SLA Targets

| Integration | Availability Target | Current | Latency p95 | Error Rate |
|-------------|-------------------|---------|-------------|------------|
| Slack | 99.9% | 99.95% | 200ms | 0.1% |
| Discord | 99.5% | 99.7% | 150ms | 0.2% |
| Telegram | 99.5% | 99.8% | 300ms | 0.1% |
| OpenAI | 99% | 99.2% | 2000ms | 0.5% |
| Stripe | 99.95% | 99.99% | 400ms | 0.01% |

### Circuit Breaker Configuration

| Integration | Threshold | Timeout | Half-Open Attempts | Reset Time |
|-------------|-----------|---------|-------------------|------------|
| Slack | 5 failures | 30s | 3 | 60s |
| Discord | 10 failures | 60s | 5 | 120s |
| OpenAI | 3 failures | 120s | 1 | 300s |
| Stripe | 3 failures | 10s | 2 | 30s |

## Version Management

### API Version Support

| System | Current | Supported | Deprecated | Sunset Date |
|--------|---------|-----------|------------|-------------|
| Internal GraphQL | 1.0.0 | 1.0.0 | - | - |
| Slack Events | v2 | v2 | v1 | 2024-01-01 |
| Discord Gateway | v10 | v9, v10 | v8 | 2024-06-01 |
| Stripe API | 2023-10-16 | 2023-* | 2022-* | 2024-12-31 |

## Testing

### Integration Test Environments

| System | Test Environment | Credentials | Data Reset |
|--------|-----------------|-------------|------------|
| Slack | Workspace: sigma-test | Vault: slack-test | Daily |
| Discord | Server: SIGMA Test | Vault: discord-test | Daily |
| Stripe | Test mode | Test keys | Never |
| OpenAI | Same API, test key | Vault: openai-test | N/A |

## Cross-References

- [Event Catalog](event_catalog) — Internal events
- [API Schema Evolution](api_schema_evolution) — Versioning strategy
- [Connectors Module](playbook_connectors) — Implementation details
- [Security Controls](71_Security_Controls_and_Standards) — API security


---
← **Back:** [61_Data_Classification](61_Data_Classification)
↑ **Up:** [Home](Home)
→ **Next:** [Retention Policies](63_Data_Retention_and_Erasure)
