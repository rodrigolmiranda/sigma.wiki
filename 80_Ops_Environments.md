# 80_Ops_Environments

> **Status:** Active
> **Owner:** DevOps Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Environment Matrix

| Environment | Purpose | URL | Region | Refresh Cycle | Data |
|-------------|---------|-----|--------|---------------|------|
| **Production** | Live system | app.sigma.io | Australia East | N/A | Real |
| **Staging** | Pre-production validation | staging.sigma.io | Australia East | Weekly from prod | Sanitized |
| **Development** | Development & testing | dev.sigma.io | Australia East | Daily | Synthetic |
| **DR** | Disaster recovery | dr.sigma.io | Brazil South | Real-time sync | Real |
| **Local** | Developer machines | localhost:3000 | N/A | On-demand | Synthetic |

## Environment Specifications

### Production

| Component | Configuration | Scaling | Monitoring |
|-----------|---------------|---------|------------|
| App Service | P1v3, 2-5 instances | Auto-scale on CPU | App Insights |
| Database | PostgreSQL Flexible, 2 vCores | Manual | Azure Monitor |
| Redis | Standard C1, 1GB | Fixed | Azure Monitor |
| Functions | Consumption plan | Auto 0-10 | App Insights |
| Service Bus | Standard tier | Auto | Azure Monitor |

### Staging

| Component | Configuration | Scaling | Monitoring |
|-----------|---------------|---------|------------|
| App Service | B2, 1-2 instances | Manual | App Insights |
| Database | PostgreSQL Flexible, 1 vCore | Fixed | Basic |
| Redis | Basic C0, 250MB | Fixed | Basic |
| Functions | Consumption plan | Auto 0-5 | App Insights |
| Service Bus | Basic tier | Fixed | Basic |

### Development

| Component | Configuration | Scaling | Monitoring |
|-----------|---------------|---------|------------|
| App Service | B1, 1 instance | Fixed | Minimal |
| Database | PostgreSQL Basic, 1 vCore | Fixed | None |
| Redis | Basic C0, 250MB | Fixed | None |
| Functions | Consumption plan | Auto 0-2 | Minimal |
| Service Bus | Basic tier | Fixed | None |

## Access Control

### Environment Access Matrix

| Role | Production | Staging | Development | DR |
|------|------------|---------|-------------|-----|
| DevOps | Read/Write | Read/Write | Read/Write | Read |
| Developers | Read logs | Read/Write | Read/Write | None |
| QA | Read | Read/Write | Read/Write | None |
| Support | Read logs | Read | None | None |
| Security | Audit | Audit | Audit | Audit |

### Connection Strings

| Environment | Storage | Access Method | Rotation |
|-------------|---------|---------------|----------|
| Production | Key Vault | Managed Identity | Quarterly |
| Staging | Key Vault | Service Principal | Monthly |
| Development | App Settings | Connection string | Never |
| Local | .env file | Plain text | Never |

## Deployment Configuration

### Feature Flags

| Flag | Production | Staging | Development | Purpose |
|------|------------|---------|-------------|---------|
| EnableGuardianML | false | true | true | ML moderation |
| EnableAskDB | true | true | true | RAG Q&A |
| EnableBroadcasts | true | true | true | Multi-platform messaging |
| EnableYouTube | false | true | true | YouTube integration |
| DebugLogging | false | false | true | Verbose logging |

### Environment Variables

| Variable | Purpose | Example | Secret |
|----------|---------|---------|--------|
| ASPNETCORE_ENVIRONMENT | Runtime environment | Production | No |
| APPLICATION_INSIGHTS_KEY | Telemetry | xxx-xxx-xxx | Yes |
| DATABASE_CONNECTION | Database connection | Server=... | Yes |
| REDIS_CONNECTION | Cache connection | xxx.redis.cache... | Yes |
| SERVICE_BUS_CONNECTION | Message queue | Endpoint=... | Yes |
| OPENAI_API_KEY | AI services | sk-xxx | Yes |

## Network Configuration

### DNS Records

| Record | Type | Value | TTL | Environment |
|--------|------|-------|-----|-------------|
| app.sigma.io | A | AGW IP | 3600 | Production |
| staging.sigma.io | CNAME | app-staging.azurewebsites.net | 3600 | Staging |
| dev.sigma.io | CNAME | app-dev.azurewebsites.net | 3600 | Development |
| dr.sigma.io | A | Brazil AGW IP | 3600 | DR |

### IP Restrictions

| Environment | Allowed IPs | WAF Rules | Rate Limits |
|-------------|-------------|-----------|-------------|
| Production | 0.0.0.0/0 | OWASP enabled | 1000/min |
| Staging | Office + VPN | Basic | 100/min |
| Development | Office + VPN | None | None |
| DR | 0.0.0.0/0 | OWASP enabled | 1000/min |

## Data Management

### Database Refresh

| Target | Source | Frequency | Method | Sanitization |
|--------|--------|-----------|--------|--------------|
| Staging | Production | Weekly | Backup/Restore | PII removed |
| Development | Staging | Daily | Backup/Restore | Full sanitization |
| Local | Development | On-demand | pg_dump | Synthetic data |

### Data Sanitization Rules

| Data Type | Sanitization Method | Example |
|-----------|-------------------|---------|
| Email | Replace with test+{id}@example.com | test+123@example.com |
| Names | Replace with Test User {id} | Test User 123 |
| Messages | Keep structure, randomize content | Lorem ipsum... |
| IPs | Replace with 10.0.0.x | 10.0.0.1 |
| Timestamps | Shift by random days | -7 to +7 days |

## Monitoring & Alerts

### Environment Health Checks

| Check | Production | Staging | Development | Threshold |
|-------|------------|---------|-------------|-----------|
| App availability | 1 min | 5 min | 15 min | > 99.9% |
| Database connectivity | 1 min | 5 min | None | < 100ms |
| Queue depth | 1 min | 5 min | None | < 1000 |
| Error rate | Real-time | 5 min | None | < 1% |

### Alert Routing

| Severity | Production | Staging | Development |
|----------|------------|---------|-------------|
| Critical | PagerDuty + Slack | Slack | None |
| High | Slack + Email | Email | None |
| Medium | Email | Email | None |
| Low | Dashboard | Dashboard | None |

## Disaster Recovery

### Failover Configuration

| Component | Primary | Secondary | Failover Time | Data Loss |
|-----------|---------|-----------|---------------|-----------|
| App Service | Australia East | Brazil South | < 5 min | 0 |
| Database | Australia East | Geo-replica Brazil | < 15 min | < 1 min |
| Storage | GRS replication | Automatic | < 1 min | 0 |
| CDN | Global | Automatic | Instant | 0 |

## Cross-References

- [Deployment View](43_Architecture_Deployment) — Infrastructure details
- [CI/CD Pipeline](81_Ops_CI_CD) — Deployment process
- [Backup/DR](85_Backup_DR_BC) — Recovery procedures
- [Monitoring](82_Ops_Observability) — Observability setup


---
← **Back:** [Tenant Workspace Page: Audit Logs](79_TW_Audit_Logs)
↑ **Up:** [Home](Home)
→ **Next:** [81_Ops_CI_CD](81_Ops_CI_CD)
