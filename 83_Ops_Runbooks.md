# 83_Ops_Runbooks

> **Status:** Active
> **Owner:** DevOps Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Operational procedures for routine tasks, incident response, and maintenance activities.

## Runbook Index

### Incident Response

| Runbook | Severity | Trigger | Owner | SLA |
|---------|----------|---------|-------|-----|
| [High CPU Usage](#high-cpu-usage) | High | CPU > 80% for 5 min | DevOps | 15 min |
| [Database Connection Issues](#database-connection-issues) | Critical | Connection pool exhausted | DevOps | 5 min |
| [Queue Saturation](#queue-saturation) | High | Queue depth > 10000 | DevOps | 10 min |
| [Ingest Lag](#ingest-lag) | Medium | Lag > 5 min | Platform | 30 min |
| [Cost Spike](#cost-spike) | Low | Daily cost > $500 | FinOps | 24 hours |
| [Security Incident](#security-incident) | Critical | Breach detected | Security | Immediate |

### Routine Operations

| Runbook | Frequency | Duration | Owner |
|---------|-----------|----------|-------|
| [Database Backup Verification](#database-backup-verification) | Daily | 15 min | DevOps |
| [Certificate Renewal](#certificate-renewal) | Quarterly | 1 hour | DevOps |
| [Dependency Updates](#dependency-updates) | Monthly | 2 hours | Engineering |
| [Capacity Planning Review](#capacity-planning-review) | Monthly | 1 hour | Architecture |
| [Disaster Recovery Test](#disaster-recovery-test) | Quarterly | 4 hours | DevOps |

## Incident Response Runbooks

### High CPU Usage

**Trigger:** CPU utilization > 80% for 5 minutes

**Steps:**
1. **Identify** (2 min)
   ```bash
   az monitor metrics list --resource /subscriptions/{sub}/resourceGroups/{rg}/providers/Microsoft.Web/sites/{app} --metric CpuPercentage
   ```

2. **Analyze** (3 min)
   - Check App Insights for slow queries
   - Review current traffic patterns
   - Identify resource-intensive operations

3. **Mitigate** (5 min)
   - Scale out: `az appservice plan update --name {plan} --number-of-workers 3`
   - Enable circuit breaker if specific endpoint
   - Clear cache if stale data suspected

4. **Verify** (2 min)
   - Confirm CPU dropping
   - Check response times normalizing
   - Monitor for 10 minutes

5. **Document** (3 min)
   - Create incident ticket
   - Update metrics dashboard
   - Schedule root cause analysis

### Database Connection Issues

**Trigger:** Connection pool exhaustion or timeout errors

**Steps:**
1. **Immediate Response** (1 min)
   - Check database server status
   - Verify network connectivity

2. **Diagnostics** (2 min)
   ```sql
   SELECT count(*) FROM pg_stat_activity;
   SELECT state, count(*) FROM pg_stat_activity GROUP BY state;
   ```

3. **Remediation** (2 min)
   - Kill idle connections: `SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE state = 'idle' AND state_change < now() - interval '10 minutes';`
   - Restart connection pool if needed
   - Scale database if at capacity

4. **Prevention**
   - Review connection pool settings
   - Implement connection timeout policies
   - Add monitoring alerts

### Queue Saturation

**Trigger:** Message queue depth > 10,000 messages

**Reference:** [Detailed Runbook](runbook_queue_saturation)

**Quick Steps:**
1. Check processing rate vs incoming rate
2. Scale workers: Increase function app instances
3. Verify no poison messages blocking queue
4. Enable batch processing if appropriate
5. Monitor drain rate

### Ingest Lag

**Trigger:** Message processing lag > 5 minutes

**Reference:** [Detailed Runbook](runbook_ingest_lag)

**Quick Steps:**
1. Check webhook health across platforms
2. Verify worker functions running
3. Look for rate limiting from platforms
4. Scale ingest workers if needed
5. Check for large batch processing

### Cost Spike

**Trigger:** Daily Azure cost exceeds $500

**Reference:** [Detailed Runbook](runbook_cost_spike)

**Quick Steps:**
1. Identify cost driver in Cost Management
2. Check for runaway resources
3. Verify auto-scaling limits
4. Review recent deployments
5. Implement cost controls

### Security Incident

**Trigger:** Suspected breach or vulnerability exploitation

**Steps:**
1. **Contain** (Immediate)
   - Isolate affected systems
   - Revoke compromised credentials
   - Block malicious IPs

2. **Assess** (15 min)
   - Determine scope of breach
   - Identify affected data
   - Review audit logs

3. **Eradicate** (30 min)
   - Remove malicious code
   - Patch vulnerabilities
   - Reset affected accounts

4. **Recover** (1 hour)
   - Restore from clean backup
   - Verify system integrity
   - Resume normal operations

5. **Document** (2 hours)
   - Complete incident report
   - Notify stakeholders per policy
   - Schedule post-mortem

## Routine Operations Runbooks

### Database Backup Verification

**Frequency:** Daily at 6 AM UTC

**Steps:**
1. Verify backup completion
   ```bash
   az postgres flexible-server backup list --name {server} --resource-group {rg}
   ```

2. Test restore to staging
   ```bash
   az postgres flexible-server restore --name {staging-server} --source-server {prod-server} --restore-time {timestamp}
   ```

3. Validate data integrity
   - Row counts match
   - Recent transactions present
   - No corruption errors

4. Clean up test restore

5. Log verification status

### Certificate Renewal

**Frequency:** 30 days before expiration

**Steps:**
1. Generate new certificate
2. Update Key Vault
3. Update App Service bindings
4. Test HTTPS endpoints
5. Update monitoring
6. Document renewal

### Dependency Updates

**Frequency:** Monthly

**Steps:**
1. Run dependency audit
   ```bash
   dotnet list package --outdated
   npm audit
   ```

2. Review security advisories
3. Update in development environment
4. Run full test suite
5. Deploy to staging
6. Monitor for issues
7. Deploy to production

### Capacity Planning Review

**Frequency:** Monthly

**Metrics to Review:**
- Resource utilization trends
- Growth projections
- Cost per transaction
- Performance benchmarks

**Actions:**
- Adjust auto-scaling rules
- Plan infrastructure changes
- Update budgets
- Schedule upgrades

### Disaster Recovery Test

**Frequency:** Quarterly

**Steps:**
1. **Notification** (1 week prior)
   - Inform stakeholders
   - Schedule maintenance window

2. **Failover Test** (2 hours)
   - Trigger DR failover
   - Verify data consistency
   - Test all critical functions
   - Measure RTO/RPO

3. **Failback** (1 hour)
   - Restore primary region
   - Sync data changes
   - Verify normal operations

4. **Report** (1 hour)
   - Document results
   - Update DR procedures
   - Address gaps

## Escalation Matrix

| Severity | Response Time | Primary | Escalation 1 | Escalation 2 |
|----------|--------------|---------|--------------|--------------|
| Critical | < 5 min | On-call DevOps | Platform Lead | CTO |
| High | < 15 min | On-call DevOps | Team Lead | Platform Lead |
| Medium | < 1 hour | DevOps Team | Team Lead | - |
| Low | < 24 hours | DevOps Team | - | - |

## Communication Templates

### Incident Start
```
🔴 INCIDENT: [Title]
Severity: [Critical/High/Medium/Low]
Impact: [User-facing impact]
Status: Investigating
Next Update: In 15 minutes
```

### Incident Update
```
🟡 UPDATE: [Title]
Status: [Investigating/Mitigating/Monitoring]
Progress: [What's been done]
ETA: [Resolution estimate]
Next Update: In [X] minutes
```

### Incident Resolution
```
🟢 RESOLVED: [Title]
Duration: [Start] - [End]
Root Cause: [Brief description]
Impact: [What was affected]
Follow-up: Post-mortem scheduled for [Date]
```

## Cross-References

- [Incident Response](86_Oncall_Escalation) — Escalation procedures
- [Monitoring](82_Ops_Observability) — Alert configuration
- [CI/CD](81_Ops_CI_CD) — Deployment procedures
- [Environments](80_Ops_Environments) — Environment details


---
← **Back:** [Dashboards Spec](82_Ops_Observability)
↑ **Up:** [Home](Home)
→ **Next:** [84_Ops_SLOs_SLIs](84_Ops_SLOs_SLIs)
