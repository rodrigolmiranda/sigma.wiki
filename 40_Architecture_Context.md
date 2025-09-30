# 40_Architecture_Context

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## System Context

The SIGMA platform operates as a SaaS multi-tenant system that integrates with external chat platforms to provide analytics, engagement, and moderation capabilities.

### External Systems

```mermaid
graph TB
    subgraph "Chat Platforms"
        SLACK[Slack]
        DISCORD[Discord]
        TELEGRAM[Telegram]
        YOUTUBE[YouTube Live]
    end

    subgraph "SIGMA Platform"
        CORE[Core System]
    end

    subgraph "External Services"
        OIDC[OIDC Providers]
        AZURE[Azure Services]
        OPENAI[OpenAI API]
    end

    subgraph "Users"
        ADMIN[Administrators]
        MOD[Moderators]
        ANALYST[Analysts]
    end

    SLACK -->|Webhook| CORE
    DISCORD -->|Bot API| CORE
    TELEGRAM -->|Bot API| CORE
    YOUTUBE -->|API| CORE

    CORE -->|Auth| OIDC
    CORE -->|Infrastructure| AZURE
    CORE -->|ML/AI| OPENAI

    ADMIN -->|HTTPS| CORE
    MOD -->|HTTPS| CORE
    ANALYST -->|HTTPS| CORE
```

### Trust Boundaries

| Boundary | Description | Security Controls |
|----------|-------------|-------------------|
| Internet → Platform | Public API access | TLS, Rate limiting, WAF |
| Platform → Chat APIs | Outbound integrations | API keys, OAuth tokens |
| Platform → Azure | Cloud services | Managed identities, VNet |
| Tenant → Tenant | Multi-tenancy | Row-level security, isolation |

## Technology Stack

.NET 10 (C# 14), GraphQL (Hot Chocolate), EF Core + PostgreSQL, Azure Queues/Functions, Blob, Key Vault, App Insights, OpenTelemetry, optional Redis (Phase 2), pgvector (Phase 2).

## Patterns

* Clean Architecture layers
* Lightweight CQRS (command/query handlers)
* Outbox pattern for reliable events
* DataLoader for N+1 mitigation
* Persisted GraphQL queries with complexity & depth limits

## Key Architecture Decisions

| Decision | Rationale | Trade-offs |
|----------|-----------|------------|
| Multi-tenant DB | Cost efficiency, simpler ops | Complex isolation logic |
| GraphQL API | Flexible querying, single endpoint | Complexity limits needed |
| Event sourcing | Audit trail, replay capability | Storage overhead |
| Queue-based ingestion | Resilience, scale | Eventual consistency |

## Cross-References

- [Container View](41_Architecture_Containers) — Internal structure
- [Deployment View](43_Architecture_Deployment) — Infrastructure
- [Runtime Sequences](44_Architecture_Runtime_Sequences) — Key flows
- [Scaling Plan](scaling_plan) — Growth strategy


---
← **Back:** [Tenant Workspace Page: Engagement Analytics](39_TW_Engagement_Analytics)
↑ **Up:** [Home](Home)
→ **Next:** [41_Architecture_Containers](41_Architecture_Containers)
