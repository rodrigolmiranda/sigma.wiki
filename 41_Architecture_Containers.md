# 41_Architecture_Containers

> **Status:** Draft
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Container Overview

The SIGMA platform is composed of multiple containers (deployable units) that work together to provide the complete functionality.

## Container Diagram

```mermaid
graph TB
    subgraph "Web Tier"
        SPA[React SPA<br/>TypeScript, Vite]
        API[GraphQL API<br/>.NET 10, Hot Chocolate]
    end

    subgraph "Application Tier"
        INGEST[Ingest Workers<br/>Azure Functions]
        GUARDIAN[Guardian Pipeline<br/>Azure Functions]
        ANALYTICS[Analytics Engine<br/>.NET Service]
        BROADCAST[Broadcast Service<br/>.NET Service]
    end

    subgraph "Data Tier"
        PG[(PostgreSQL<br/>Primary DB)]
        REDIS[(Redis<br/>Cache)]
        BLOB[Azure Blob<br/>Object Storage]
        QUEUE[Azure Service Bus<br/>Message Queue]
    end

    subgraph "AI/ML Tier"
        VECTOR[(pgvector<br/>Embeddings)]
        OPENAI[OpenAI API<br/>External]
    end

    SPA -->|HTTPS| API
    API -->|EF Core| PG
    API -->|StackExchange| REDIS
    API -->|Commands| QUEUE

    INGEST -->|Messages| QUEUE
    INGEST -->|Write| PG

    GUARDIAN -->|Process| QUEUE
    GUARDIAN -->|ML| OPENAI

    ANALYTICS -->|Read| PG
    ANALYTICS -->|Cache| REDIS

    BROADCAST -->|Send| QUEUE
    BROADCAST -->|Templates| BLOB
```

## Container Specifications

### Frontend Containers

| Container | Technology | Purpose | Interfaces |
|-----------|------------|---------|------------|
| React SPA | React 18, TypeScript, Vite | User interface | GraphQL over HTTPS |
| Admin Portal | React 18 | Internal admin UI | GraphQL over HTTPS |

### API Containers

| Container | Technology | Purpose | Interfaces |
|-----------|------------|---------|------------|
| GraphQL API | .NET 10, Hot Chocolate | Primary API | HTTPS, WebSocket subscriptions |
| Webhook Receiver | .NET 10 | Platform webhooks | HTTPS endpoints |
| Auth Service | .NET 10, OIDC | Authentication | OAuth2/OIDC |

### Worker Containers

| Container | Technology | Purpose | Scaling |
|-----------|------------|---------|---------|
| Ingest Workers | Azure Functions | Process chat messages | Auto-scale 1-10 |
| Guardian Pipeline | Azure Functions | Content moderation | Auto-scale 1-5 |
| Analytics Engine | .NET Service | Calculate metrics | Single instance |
| Broadcast Service | .NET Service | Outbound messaging | Scale per platform |
| Export Workers | Azure Functions | Data exports | On-demand |

### Data Containers

| Container | Technology | Purpose | Configuration |
|-----------|------------|---------|---------------|
| PostgreSQL | v15, Azure Database | Primary data store | Multi-tenant, RLS |
| Redis | v7, Azure Cache | Caching layer | 1GB standard |
| Azure Blob Storage | Hot tier | Files, exports | Lifecycle policies |
| Azure Service Bus | Standard tier | Message queue | Multiple topics |
| pgvector | Extension | Vector embeddings | Phase 2 |

## Container Interactions

### Synchronous Interactions

| From | To | Protocol | Purpose |
|------|-----|----------|---------|
| SPA | GraphQL API | HTTPS/WSS | Queries, mutations, subscriptions |
| GraphQL API | PostgreSQL | TCP | Data persistence |
| GraphQL API | Redis | TCP | Cache read/write |
| GraphQL API | Auth Service | HTTPS | Token validation |

### Asynchronous Interactions

| From | To | Via | Message Type |
|------|-----|-----|--------------|
| Webhook Receiver | Ingest Workers | Queue | IngestMessage |
| Ingest Workers | Guardian Pipeline | Queue | ContentToModerate |
| Guardian Pipeline | Analytics Engine | Queue | ViolationEvent |
| GraphQL API | Broadcast Service | Queue | BroadcastCommand |

## Security Boundaries

| Container | Network | Authentication | Encryption |
|-----------|---------|----------------|------------|
| React SPA | Public | Bearer token | HTTPS |
| GraphQL API | Public | JWT validation | TLS 1.2+ |
| PostgreSQL | Private VNet | Connection string | TLS, at-rest |
| Workers | Private VNet | Managed identity | In-transit |

## Deployment Units

| Unit | Containers | Platform | Scaling |
|------|------------|----------|---------|
| Web App | SPA, GraphQL API | App Service | Horizontal |
| Function App | All workers | Azure Functions | Auto-scale |
| Database | PostgreSQL | Azure Database | Vertical |
| Cache | Redis | Azure Cache | Fixed |
| Storage | Blob, Queue | Azure Storage | Managed |

## Container Health Checks

| Container | Health Endpoint | Liveness Probe | Readiness Probe |
|-----------|----------------|----------------|-----------------|
| GraphQL API | /health | TCP 443 | /health/ready |
| Ingest Workers | Function monitor | Process check | Queue depth |
| PostgreSQL | pg_isready | TCP 5432 | Query execution |
| Redis | PING command | TCP 6379 | Memory check |

## Cross-References

- [System Context](40_Architecture_Context) — External view
- [Component View](42_Architecture_Components) — Internal components
- [Deployment View](43_Architecture_Deployment) — Infrastructure mapping
- [Runtime Sequences](44_Architecture_Runtime_Sequences) — Dynamic behavior


---
← **Back:** [40_Architecture_Context](40_Architecture_Context)
↑ **Up:** [Home](Home)
→ **Next:** [42_Architecture_Components](42_Architecture_Components)
