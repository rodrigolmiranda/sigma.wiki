# 85_Backup_DR_BC

> **Status:** Active
> **Owner:** DevOps Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Backup strategy, disaster recovery procedures, and business continuity planning to ensure system resilience and data protection.

## Backup Strategy

### Backup Scope

| Component | Data Type | Criticality | RPO | RTO |
|-----------|-----------|-------------|-----|-----|
| PostgreSQL Database | Transactional data | Critical | 1 hour | 4 hours |
| Blob Storage | Files, exports | High | 24 hours | 8 hours |
| Configuration | Settings, secrets | Critical | 1 hour | 1 hour |
| Application Code | Deployments | High | 0 (Git) | 30 minutes |
| Monitoring Data | Logs, metrics | Medium | 24 hours | 24 hours |

### Backup Schedule

| Component | Type | Frequency | Retention | Storage Location |
|-----------|------|-----------|-----------|------------------|
| Database | Full | Daily 2 AM UTC | 30 days | Geo-redundant storage |
| Database | Incremental | Hourly | 7 days | Regional storage |
| Database | Transaction log | Continuous | 7 days | Regional storage |
| Blob Storage | Snapshot | Daily | 30 days | GRS replication |
| Configuration | Export | On change | 90 days | Git + Key Vault |

### Backup Verification

| Verification Type | Frequency | Process | Success Criteria |
|------------------|-----------|---------|------------------|
| Backup completion | Daily | Automated check | No failed jobs |
| Restore test | Weekly | Restore to test environment | Data integrity verified |
| Full DR test | Quarterly | Complete failover | RTO/RPO met |

## Disaster Recovery Plan

### DR Architecture

```mermaid
graph LR
    subgraph "Primary Region (Australia East)"
        PROD[Production]
        DB_PROD[(Database)]
        STORAGE_PROD[Storage]
    end

    subgraph "DR Region (Brazil South)"
        DR[DR Standby]
        DB_DR[(Database Replica)]
        STORAGE_DR[Storage Copy]
    end

    PROD --> DB_PROD
    PROD --> STORAGE_PROD

    DB_PROD -->|Async Replication| DB_DR
    STORAGE_PROD -->|GRS| STORAGE_DR

    DR -.-> DB_DR
    DR -.-> STORAGE_DR
```

### Failure Scenarios

| Scenario | Impact | RPO | RTO | Response |
|----------|--------|-----|-----|----------|
| App Service failure | Service unavailable | 0 | 5 min | Auto-failover to slot |
| Database failure | Data unavailable | 1 hour | 1 hour | Promote replica |
| Region failure | Complete outage | 1 hour | 4 hours | DR activation |
| Data corruption | Data integrity | Variable | 4 hours | Point-in-time restore |
| Cyber attack | System compromise | 1 hour | 8 hours | Isolate and restore |

### DR Activation Procedures

#### Phase 1: Detection (0-15 minutes)

1. **Alert triggered**
   - Monitor alerts fire
   - On-call engineer notified

2. **Initial assessment**
   - Verify failure scope
   - Check secondary systems
   - Estimate recovery time

3. **Decision point**
   - Minor issue: Fix in place
   - Major issue: Initiate DR

#### Phase 2: Activation (15-60 minutes)

1. **Notify stakeholders**
   ```
   Subject: DR Activation - [Region] Failure
   Status: Initiating disaster recovery
   ETA: Services restored in ~4 hours
   Updates: Every 30 minutes
   ```

2. **Prepare DR environment**
   ```bash
   # Verify DR resources ready
   az webapp show --name sigma-dr --resource-group sigma-dr-rg

   # Check database replica status
   az postgres server replica list --name sigma-prod-db --resource-group sigma-prod-rg
   ```

3. **Data verification**
   - Check replication lag
   - Verify last backup time
   - Assess potential data loss

#### Phase 3: Failover (1-2 hours)

1. **Database failover**
   ```bash
   # Promote DR replica to primary
   az postgres server update --name sigma-dr-db --resource-group sigma-dr-rg --replica-capacity 5
   ```

2. **Application failover**
   ```bash
   # Update connection strings
   az webapp config connection-string set --name sigma-dr --resource-group sigma-dr-rg

   # Start DR app service
   az webapp start --name sigma-dr --resource-group sigma-dr-rg
   ```

3. **DNS failover**
   ```bash
   # Update DNS to point to DR
   az network dns record-set a update --name app --zone sigma.io --ipv4-address <DR-IP>
   ```

#### Phase 4: Validation (2-3 hours)

1. **Service checks**
   - Health endpoints responding
   - Authentication working
   - Database connectivity verified

2. **Functional tests**
   - Critical user flows
   - Data integrity checks
   - Integration points

3. **Performance validation**
   - Response times acceptable
   - No errors in logs
   - Monitoring active

#### Phase 5: Stabilization (3-4 hours)

1. **Monitor closely**
   - Watch error rates
   - Check performance metrics
   - Verify data flow

2. **Communicate status**
   - Update stakeholders
   - Post public status
   - Document issues

## Business Continuity Plan

### Critical Business Functions

| Function | Priority | Max Downtime | Workaround |
|----------|----------|--------------|------------|
| User authentication | P0 | 1 hour | Cache tokens extended |
| Message ingestion | P0 | 2 hours | Queue messages |
| Poll creation | P1 | 4 hours | Manual via API |
| Analytics | P2 | 24 hours | Delayed processing |
| Billing | P1 | 8 hours | Manual reconciliation |

### Communication Plan

| Audience | Channel | Frequency | Owner |
|----------|---------|-----------|-------|
| Executive team | Email + Phone | Immediate + 30 min | Incident Commander |
| Customers | Status page | 15 minutes | Support lead |
| Engineering | Slack | Continuous | Tech lead |
| Support team | Teams call | 30 minutes | Support manager |
| Public | Twitter | Hourly | Marketing |

### Recovery Priorities

1. **Immediate (0-1 hour)**
   - Restore authentication
   - Enable read-only access
   - Activate status page

2. **Critical (1-4 hours)**
   - Database access
   - Message ingestion
   - Core API functions

3. **Important (4-8 hours)**
   - Full functionality
   - Background jobs
   - Integrations

4. **Standard (8-24 hours)**
   - Analytics processing
   - Reports generation
   - Non-critical features

## Backup Restoration Procedures

### Database Restoration

```bash
# Point-in-time restore
az postgres server restore \
  --name sigma-restored \
  --source-server sigma-prod-db \
  --restore-point-in-time "2025-09-29T10:00:00Z" \
  --resource-group sigma-prod-rg

# Verify restoration
psql -h sigma-restored.postgres.database.azure.com -U admin -d sigma -c "SELECT COUNT(*) FROM tenants;"
```

### File Storage Restoration

```bash
# Restore from snapshot
az storage blob copy start-batch \
  --source-account snapshots \
  --destination-account sigma-storage \
  --pattern "*"

# Verify files
az storage blob list --account-name sigma-storage --container-name backups
```

### Configuration Restoration

```bash
# Restore Key Vault secrets
az keyvault secret restore --file backup.json --vault-name sigma-prod-kv

# Restore app settings
az webapp config appsettings set --name sigma-app --settings @appsettings.json
```

## Testing Schedule

### DR Testing Matrix

| Test Type | Frequency | Duration | Participants | Success Criteria |
|-----------|-----------|----------|--------------|------------------|
| Backup verification | Daily | 5 min | Automated | All backups complete |
| Restore test | Weekly | 1 hour | DevOps | Data integrity 100% |
| Failover test | Monthly | 2 hours | Platform team | RTO < target |
| Full DR drill | Quarterly | 4 hours | All teams | Complete recovery |
| Tabletop exercise | Annual | 2 hours | Leadership | Process validated |

### Test Scenarios

| Scenario | Test Method | Expected Result | Last Tested |
|----------|-------------|-----------------|-------------|
| Database crash | Kill DB process | Auto-failover < 5 min | 2024-09-15 |
| Storage failure | Disconnect storage | Switch to backup | 2024-09-01 |
| Region outage | Block region access | DR activation | 2024-08-15 |
| Data corruption | Corrupt test data | Restore from backup | 2024-09-20 |
| Ransomware | Simulate encryption | Isolate and restore | 2024-07-30 |

## Recovery Validation

### Checkpoints

- [ ] All services responding
- [ ] Database connections working
- [ ] Authentication functional
- [ ] Webhooks receiving
- [ ] Message processing active
- [ ] No data loss beyond RPO
- [ ] Performance acceptable
- [ ] Monitoring operational
- [ ] Alerts configured
- [ ] Documentation updated

### Post-Recovery Actions

1. **Immediate**
   - Verify system stability
   - Check for data gaps
   - Review performance

2. **Short-term (24 hours)**
   - Sync any missing data
   - Update documentation
   - Prepare status report

3. **Long-term (1 week)**
   - Conduct post-mortem
   - Update procedures
   - Plan improvements
   - Test fixes

## Improvement Plan

| Improvement | Priority | Status | Target |
|-------------|----------|--------|--------|
| Reduce RTO to 2 hours | High | Planning | Q1 2025 |
| Active-active configuration | Medium | Research | Q3 2025 |
| Automated DR activation | High | In progress | Q4 2024 |
| Chaos engineering | Medium | Planning | Q2 2025 |

## Cross-References

- [Environments](80_Ops_Environments) — Environment details
- [Runbooks](83_Ops_Runbooks) — Operational procedures
- [SLOs](84_Ops_SLOs_SLIs) — Recovery targets
- [Incident Response](86_Oncall_Escalation) — Escalation procedures


---
← **Back:** [84_Ops_SLOs_SLIs](84_Ops_SLOs_SLIs)
↑ **Up:** [Home](Home)
→ **Next:** [Incident Response](86_Oncall_Escalation)
