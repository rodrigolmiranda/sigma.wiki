# 81_Ops_CI_CD

> **Status:** Active
> **Owner:** DevOps Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## CI/CD Overview

Continuous Integration and Deployment using Azure DevOps with branch-based deployments and automated quality gates.

## Pipeline Architecture

```mermaid
graph LR
    subgraph "Source Control"
        GIT[GitHub]
    end

    subgraph "CI Pipeline"
        BUILD[Build]
        TEST[Test]
        SCAN[Security Scan]
        PACKAGE[Package]
    end

    subgraph "CD Pipeline"
        DEV[Deploy Dev]
        STAGING[Deploy Staging]
        PROD[Deploy Prod]
    end

    GIT -->|Push| BUILD
    BUILD --> TEST
    TEST --> SCAN
    SCAN --> PACKAGE

    PACKAGE -->|Auto| DEV
    DEV -->|Manual| STAGING
    STAGING -->|Approval| PROD
```

## Branch Strategy

### GitFlow Model

| Branch | Purpose | Deploy To | Protection |
|--------|---------|-----------|------------|
| main | Production-ready | Production | Required reviews, no force push |
| develop | Integration | Development | Required reviews |
| feature/* | New features | None | None |
| hotfix/* | Emergency fixes | Staging → Prod | Fast-track approval |
| release/* | Release candidates | Staging | Version tagging |

### Branch Policies

| Policy | main | develop | feature |
|--------|------|---------|---------|
| Require PR | Yes | Yes | No |
| Minimum reviewers | 2 | 1 | 0 |
| Build validation | Yes | Yes | Yes |
| Comment resolution | Required | Required | Optional |

## Build Pipeline

### Stages

| Stage | Duration | Tools | Success Criteria |
|-------|----------|-------|------------------|
| Restore | 1 min | NuGet, npm | All packages restored |
| Build | 2 min | MSBuild, Webpack | Zero errors |
| Unit Test | 3 min | xUnit, Jest | 100% pass, >80% coverage |
| Integration Test | 5 min | TestContainers | 100% pass |
| Security Scan | 2 min | SonarQube, OWASP | No high/critical |
| Package | 1 min | Docker, zip | Artifacts created |

### Build Configuration

```yaml
trigger:
  branches:
    include:
      - main
      - develop
      - feature/*

pool:
  vmImage: 'ubuntu-latest'

stages:
  - stage: Build
    jobs:
      - job: BuildJob
        steps:
          - task: DotNetCoreCLI@2
            displayName: 'Restore'
          - task: DotNetCoreCLI@2
            displayName: 'Build'
          - task: DotNetCoreCLI@2
            displayName: 'Test'
```

## Release Pipeline

### Deployment Stages

| Stage | Trigger | Approval | Tests | Rollback |
|-------|---------|----------|-------|----------|
| Development | Auto on develop | None | Smoke | Auto |
| Staging | Manual | QA Team | Full E2E | Manual |
| Production | Manual | Product + DevOps | Smoke + Monitor | Instant swap |

### Deployment Process

1. **Pre-deployment**
   - Create backup
   - Health check
   - Notify team

2. **Deployment**
   - Deploy to slot
   - Run migrations
   - Warm up instance

3. **Validation**
   - Smoke tests
   - Health checks
   - Performance baseline

4. **Swap**
   - Blue-green swap
   - DNS update (if needed)
   - Cache invalidation

5. **Post-deployment**
   - Monitor metrics
   - Check alerts
   - Update documentation

## Quality Gates

### Automated Gates

| Gate | Threshold | Action on Failure |
|------|-----------|------------------|
| Code coverage | > 80% | Block build |
| Unit tests | 100% pass | Block build |
| Security vulnerabilities | No high/critical | Block build |
| Code smells | < 50 | Warning |
| Technical debt | < 5 days | Warning |
| Performance regression | < 10% | Block staging |

### Manual Gates

| Gate | Approver | Criteria |
|------|----------|----------|
| Staging deployment | QA Lead | Test plan complete |
| Production deployment | Product Owner | Acceptance criteria met |
| Hotfix deployment | On-call engineer | Incident resolved |

## Rollback Procedures

### Rollback Triggers

| Trigger | Detection Time | Action |
|---------|---------------|--------|
| Health check failure | < 1 min | Auto rollback |
| Error rate > 5% | < 5 min | Auto rollback |
| Performance degradation > 20% | < 10 min | Manual rollback |
| Customer reported issue | Variable | Manual rollback |

### Rollback Process

1. **Immediate** (< 1 minute)
   - Swap deployment slots
   - Revert traffic routing

2. **Database rollback** (< 5 minutes)
   - Run down migrations
   - Restore from backup if needed

3. **Cache clear** (< 2 minutes)
   - Flush Redis
   - Invalidate CDN

4. **Verification**
   - Run health checks
   - Verify functionality
   - Check metrics

## Feature Flags

### Flag Management

| Flag Type | Owner | Rollout Strategy | Monitoring |
|-----------|-------|------------------|------------|
| Release | Product | Percentage-based | Business metrics |
| Operational | DevOps | On/off | System metrics |
| Experiment | Product | A/B testing | Conversion metrics |
| Kill switch | DevOps | Instant | Error rates |

### LaunchDarkly Integration

```json
{
  "flags": {
    "new-poll-ui": {
      "environments": {
        "production": { "on": false, "rollout": 10 },
        "staging": { "on": true, "rollout": 100 },
        "development": { "on": true, "rollout": 100 }
      }
    }
  }
}
```

## Artifact Management

### Artifact Types

| Type | Storage | Retention | Naming |
|------|---------|-----------|--------|
| Docker images | ACR | 30 days | app:v{version}-{build} |
| NuGet packages | Azure Artifacts | 90 days | {package}.{version}.nupkg |
| npm packages | Azure Artifacts | 90 days | @sigma/{package}@{version} |
| Build drops | Azure Storage | 30 days | {build}-{date}.zip |

## Secrets Management

### Secret Types

| Type | Storage | Rotation | Access |
|------|---------|----------|--------|
| API keys | Key Vault | Quarterly | Managed identity |
| Certificates | Key Vault | Annual | App Service binding |
| Connection strings | Key Vault | Monthly | App settings reference |
| Service principals | Azure AD | Annual | DevOps service connection |

## Monitoring

### Pipeline Metrics

| Metric | Target | Current | Trend |
|--------|--------|---------|-------|
| Build success rate | > 95% | 97% | ↑ |
| Build duration | < 10 min | 8 min | → |
| Deployment frequency | Daily | 2/day | ↑ |
| Lead time | < 2 hours | 1.5 hours | ↓ |
| MTTR | < 30 min | 25 min | ↓ |

## Cross-References

- [Environments](80_Ops_Environments) — Environment configuration
- [Testing Strategy](90_Testing_Strategy) — Test automation
- [Deployment View](43_Architecture_Deployment) — Infrastructure
- [Feature Flags](ga_pg_07_1_feature_flags) — Flag management


---
← **Back:** [80_Ops_Environments](80_Ops_Environments)
↑ **Up:** [Home](Home)
→ **Next:** [Dashboards Spec](82_Ops_Observability)
