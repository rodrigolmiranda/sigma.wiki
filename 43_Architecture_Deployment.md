# 43_Architecture_Deployment

> **Status:** Draft
> **Owner:** DevOps Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Deployment Overview

SIGMA deploys to Azure using PaaS services with blue-green deployment strategy for zero-downtime releases.

## Deployment Diagram

```mermaid
graph TB
    subgraph "Azure Region - Australia East"
        subgraph "Production Environment"
            subgraph "App Service Plan"
                BLUE[Blue Slot<br/>App Service]
                GREEN[Green Slot<br/>App Service]
            end

            subgraph "Function App"
                WORKERS[Function Workers<br/>Consumption Plan]
            end

            subgraph "Data Services"
                PGPROD[(PostgreSQL<br/>Flexible Server)]
                REDISPROD[(Redis Cache<br/>Standard)]
                BLOBPROD[Blob Storage<br/>Hot Tier]
                SBPROD[Service Bus<br/>Standard]
            end

            subgraph "Networking"
                AGW[Application Gateway<br/>WAF v2]
                VNET[Virtual Network]
            end
        end
    end

    subgraph "External"
        CDN[Azure CDN<br/>Standard]
        DNS[Azure DNS]
        MONITOR[App Insights<br/>Log Analytics]
    end

    DNS --> CDN
    CDN --> AGW
    AGW --> BLUE
    AGW -.->|Swap| GREEN

    BLUE --> VNET
    GREEN --> VNET
    WORKERS --> VNET

    VNET --> PGPROD
    VNET --> REDISPROD
    VNET --> BLOBPROD
    VNET --> SBPROD

    BLUE --> MONITOR
    WORKERS --> MONITOR
```

## Environment Matrix

| Environment | Purpose | Region | URL | SLA |
|-------------|---------|--------|-----|-----|
| Production | Live system | Australia East | app.sigma.io | 99.9% |
| Staging | Pre-production | Australia East | staging.sigma.io | 99.5% |
| Development | Development | Australia East | dev.sigma.io | Best effort |
| DR | Disaster recovery | Brazil South | dr.sigma.io | 99.9% |

## Azure Resources

### Compute Resources

| Resource | Type | SKU | Scaling | Cost/Month |
|----------|------|-----|---------|------------|
| App Service | Web App | P1v3 | 2-5 instances | $220 |
| Function App | Consumption | - | Auto 0-10 | $50 |
| Application Gateway | WAF v2 | Standard_v2 | 2 instances | $180 |

### Data Resources

| Resource | Type | SKU | Size/Config | Cost/Month |
|----------|------|-----|-------------|------------|
| PostgreSQL | Flexible Server | B_Standard_B2ms | 2 vCores, 128GB | $140 |
| Redis Cache | Standard | C1 | 1GB | $50 |
| Storage Account | v2 | Hot | 100GB | $20 |
| Service Bus | Standard | - | 1M messages | $10 |

### Network Resources

| Resource | Configuration | Purpose | Cost/Month |
|----------|---------------|---------|------------|
| Virtual Network | 10.0.0.0/16 | Private networking | $0 |
| Private Endpoints | 4 endpoints | Secure data access | $40 |
| DNS Zone | sigma.io | Custom domain | $0.50 |
| CDN | Standard | Static content | $50 |

## Deployment Configuration

### App Service Configuration

| Setting | Value | Purpose |
|---------|-------|---------|
| Runtime | .NET 10 | Application runtime |
| Platform | 64-bit | Architecture |
| Always On | Enabled | Prevent cold starts |
| ARR Affinity | Disabled | Stateless operation |
| HTTPS Only | Enabled | Security |
| Min TLS | 1.2 | Security compliance |

### Function App Configuration

| Setting | Value | Purpose |
|---------|-------|---------|
| Runtime | .NET 10 Isolated | Function runtime |
| Plan | Consumption | Cost optimization |
| Max Instances | 10 | Scale limit |
| FUNCTIONS_WORKER_PROCESS_COUNT | 2 | Concurrency |

### Database Configuration

| Setting | Value | Purpose |
|---------|-------|---------|
| Version | PostgreSQL 15 | Database version |
| High Availability | Zone redundant | Availability |
| Backup Retention | 30 days | Compliance |
| Geo-Redundant Backup | Enabled | DR |
| Connection Pooling | Enabled | Performance |

## Security Configuration

### Network Security

| Component | Security Measures | Configuration |
|-----------|------------------|---------------|
| App Service | Private endpoints, IP restrictions | Allow AGW only |
| Database | Private endpoint, TLS enforced | No public access |
| Storage | Private endpoint, SAS tokens | No public access |
| Key Vault | Private endpoint, RBAC | Managed identities |

### Identity & Access

| Component | Authentication | Authorization |
|-----------|----------------|---------------|
| App Service | Managed Identity | Key Vault access |
| Functions | Managed Identity | Storage, Service Bus |
| Database | AAD Integration | Service principals |
| Monitoring | AAD | RBAC roles |

## Deployment Process

### Blue-Green Deployment

1. Deploy to staging slot (Green)
2. Run smoke tests
3. Warm up instances
4. Swap slots (atomic)
5. Monitor metrics
6. Rollback if needed (swap back)

### Infrastructure as Code

| Tool | Purpose | Repository |
|------|---------|------------|
| Terraform | Infrastructure provisioning | /infrastructure |
| Azure DevOps | CI/CD pipelines | /pipelines |
| ARM Templates | Resource configuration | /arm-templates |

## Monitoring & Observability

### Metrics Collection

| Source | Destination | Retention |
|--------|-------------|-----------|
| App Service | App Insights | 90 days |
| Functions | App Insights | 90 days |
| Database | Log Analytics | 30 days |
| Custom Metrics | App Insights | 90 days |

### Alerts Configuration

| Alert | Threshold | Action |
|-------|-----------|--------|
| CPU > 80% | 5 minutes | Scale out |
| Memory > 90% | 5 minutes | Investigate |
| Error rate > 1% | 1 minute | Page on-call |
| Response time > 2s | 5 minutes | Investigate |

## Disaster Recovery

### Backup Strategy

| Component | Frequency | Retention | Recovery Time |
|-----------|-----------|-----------|---------------|
| Database | Daily | 30 days | < 1 hour |
| Blob Storage | GRS replication | Continuous | < 5 minutes |
| Configuration | Git repository | Permanent | < 30 minutes |

### Failover Process

1. Detect failure (monitoring alerts)
2. Verify failure (manual check)
3. Initiate failover (DNS update)
4. Restore data (if needed)
5. Validate system
6. Communicate status

## Cross-References

- [Container View](41_Architecture_Containers) — Logical containers
- [CI/CD Pipeline](81_Ops_CI_CD) — Deployment automation
- [Environments](80_Ops_Environments) — Environment details
- [Backup/DR](85_Backup_DR_BC) — Recovery procedures


---
← **Back:** [42_Architecture_Components](42_Architecture_Components)
↑ **Up:** [Home](Home)
→ **Next:** [44_Architecture_Runtime_Sequences](44_Architecture_Runtime_Sequences)
