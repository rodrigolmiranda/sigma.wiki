# 42_Architecture_Components

> **Status:** Draft
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Component Overview

Key internal components within the primary containers, following Clean Architecture principles.

## GraphQL API Components

```mermaid
graph TB
    subgraph "API Layer"
        RESOLVERS[GraphQL Resolvers]
        DATALOADER[DataLoaders]
        AUTH_MW[Auth Middleware]
    end

    subgraph "Application Layer"
        COMMANDS[Command Handlers]
        QUERIES[Query Handlers]
        VALIDATORS[Validators]
    end

    subgraph "Domain Layer"
        AGGREGATES[Domain Aggregates]
        EVENTS[Domain Events]
        SERVICES[Domain Services]
    end

    subgraph "Infrastructure Layer"
        REPOS[Repositories]
        OUTBOX[Outbox Publisher]
        CACHE[Cache Manager]
    end

    RESOLVERS --> DATALOADER
    RESOLVERS --> COMMANDS
    RESOLVERS --> QUERIES

    COMMANDS --> VALIDATORS
    COMMANDS --> AGGREGATES
    AGGREGATES --> EVENTS

    QUERIES --> REPOS
    REPOS --> CACHE
    EVENTS --> OUTBOX
```

## Component Catalog

### API Layer Components

| Component | Responsibility | Key Classes | Dependencies |
|-----------|---------------|-------------|--------------|
| GraphQL Resolvers | Handle GraphQL operations | TenantResolver, PollResolver | MediatR, DataLoader |
| DataLoaders | Batch data fetching | TenantDataLoader | IDbContext |
| Auth Middleware | JWT validation, claims | JwtMiddleware | ITokenValidator |
| Error Handler | Global exception handling | ErrorFilter | ILogger |

### Application Layer Components

| Component | Responsibility | Pattern | Example |
|-----------|---------------|---------|---------|
| Command Handlers | Write operations | CQRS | CreatePollCommand |
| Query Handlers | Read operations | CQRS | GetTenantQuery |
| Validators | Input validation | FluentValidation | PollValidator |
| Mappers | DTO mapping | AutoMapper | TenantProfile |

### Domain Layer Components

| Component | Type | Key Entities | Invariants |
|-----------|------|--------------|------------|
| Tenant Aggregate | Aggregate Root | Tenant, Subscription | Status consistency |
| Poll Aggregate | Aggregate Root | Poll, PollOption, Vote | Vote uniqueness |
| Guardian Aggregate | Aggregate Root | Rule, Violation | Severity levels |
| User Aggregate | Entity | User, Role | Role assignments |

### Infrastructure Components

| Component | Technology | Purpose | Configuration |
|-----------|------------|---------|---------------|
| DbContext | EF Core | ORM | Multi-tenant filters |
| Repositories | Generic + Specific | Data access | IRepository<T> |
| Outbox Publisher | Background service | Reliable events | Polling interval: 5s |
| Cache Manager | IMemoryCache + Redis | Two-tier cache | TTL: 5-60 min |
| Queue Publisher | Azure Service Bus | Async messaging | Topics + subscriptions |

## Component Interactions

### Command Flow

1. Resolver receives GraphQL mutation
2. Resolver dispatches Command via MediatR
3. Command Handler validates input
4. Handler loads Aggregate from Repository
5. Aggregate applies business logic
6. Aggregate raises Domain Events
7. Handler persists Aggregate
8. Outbox captures Events
9. Background service publishes Events

### Query Flow

1. Resolver receives GraphQL query
2. DataLoader batches similar requests
3. Query Handler checks cache
4. If miss, Handler queries Repository
5. Repository applies tenant filters
6. Results mapped to DTOs
7. Cache updated
8. Response returned

## Component Configuration

### Dependency Injection

```csharp
// Simplified registration example
services.AddScoped<IDbContext, ApplicationDbContext>();
services.AddScoped(typeof(IRepository<>), typeof(Repository<>));
services.AddMediatR(typeof(CreatePollCommand));
services.AddAutoMapper(typeof(TenantProfile));
services.AddSingleton<ICacheManager, TwoTierCacheManager>();
```

### Component Settings

| Component | Setting | Default | Production |
|-----------|---------|---------|------------|
| DataLoader | Batch size | 100 | 500 |
| Cache | Default TTL | 5 min | 15 min |
| Outbox | Poll interval | 5 sec | 5 sec |
| Repository | Page size | 20 | 50 |

## Component Testing

| Component | Test Type | Coverage | Key Scenarios |
|-----------|-----------|----------|---------------|
| Aggregates | Unit | 95% | Invariants, state transitions |
| Handlers | Integration | 85% | Happy path, validation |
| Repositories | Integration | 90% | CRUD, filtering |
| Resolvers | E2E | 70% | Full request flow |

## Cross-References

- [Container View](41_Architecture_Containers) — Container structure
- [Domain Model](50_Domain_Bounded_Contexts) — Domain details
- [Class Diagrams](class_aggregate_diagrams) — Detailed class structure
- [Testing Strategy](90_Testing_Strategy) — Component testing


---
← **Back:** [41_Architecture_Containers](41_Architecture_Containers)
↑ **Up:** [Home](Home)
→ **Next:** [43_Architecture_Deployment](43_Architecture_Deployment)
