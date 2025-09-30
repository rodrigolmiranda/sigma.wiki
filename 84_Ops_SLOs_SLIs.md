# 84_Ops_SLOs_SLIs

> **Status:** Active
> **Owner:** Platform Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Service Level Objectives (SLOs) and Service Level Indicators (SLIs) defining reliability targets and measurement methods.

## Service Level Objectives

### Platform-Wide SLOs

| SLO | Target | Current | Error Budget | Window |
|-----|--------|---------|--------------|--------|
| **Availability** | 99.9% | 99.95% | 43.2 min/month | 30 days |
| **Latency (p95)** | < 500ms | 320ms | N/A | 5 minutes |
| **Error Rate** | < 1% | 0.3% | 1% of requests | 5 minutes |
| **Ingestion Lag** | < 2s | 1.5s | N/A | 1 minute |

### Per-Service SLOs

| Service | Availability | Latency p95 | Error Rate | Notes |
|---------|--------------|-------------|------------|-------|
| GraphQL API | 99.9% | < 500ms | < 1% | User-facing |
| Ingest Workers | 99.5% | < 2s | < 0.5% | Platform webhooks |
| Guardian Pipeline | 99% | < 5s | < 2% | Async processing |
| Analytics Engine | 99% | < 30s | < 1% | Batch processing |
| Database | 99.95% | < 100ms | < 0.1% | Critical path |

## Service Level Indicators

### Availability SLI

**Definition:** Percentage of successful requests
```
SLI = (Successful Requests / Total Requests) * 100
```

**Measurement:**
- Source: Application Gateway metrics
- Successful: HTTP 2xx, 3xx responses
- Failed: HTTP 5xx responses (4xx excluded)
- Window: 5-minute rolling

### Latency SLI

**Definition:** Response time at 95th percentile
```
SLI = percentile(response_time, 95)
```

**Measurement:**
- Source: App Insights custom metrics
- Metric: Request duration
- Excludes: Static assets, health checks
- Window: 5-minute rolling

### Error Rate SLI

**Definition:** Percentage of failed requests
```
SLI = (Failed Requests / Total Requests) * 100
```

**Measurement:**
- Source: App Insights exceptions
- Failed: Unhandled exceptions, 5xx responses
- Excludes: Client errors (4xx)
- Window: 5-minute rolling

### Ingestion Lag SLI

**Definition:** Time from platform event to database write
```
SLI = timestamp_written - timestamp_received
```

**Measurement:**
- Source: Custom telemetry
- Start: Webhook received timestamp
- End: Database write confirmation
- Window: 1-minute average

## Error Budget Policy

### Budget Calculation

```
Monthly Error Budget = (1 - SLO) * Total Time
Example: (1 - 0.999) * 43,200 minutes = 43.2 minutes/month
```

### Budget Status

| Service | Budget | Used | Remaining | Status |
|---------|--------|------|-----------|--------|
| Platform Overall | 43.2 min | 21.6 min | 21.6 min | 🟢 Healthy |
| GraphQL API | 43.2 min | 15 min | 28.2 min | 🟢 Healthy |
| Database | 21.6 min | 5 min | 16.6 min | 🟢 Healthy |

### Budget Burn Rate Alerts

| Burn Rate | Window | Alert | Action |
|-----------|--------|-------|--------|
| > 14.4x | 1 hour | Page | Immediate response |
| > 6x | 6 hours | Urgent | Investigate within 1 hour |
| > 3x | 24 hours | Warning | Review next business day |
| > 1x | 7 days | Info | Track in weekly review |

### Budget Consumption Actions

| Budget Remaining | Action |
|-----------------|--------|
| > 50% | Normal operations |
| 25-50% | Review recent incidents, increase monitoring |
| 10-25% | Freeze non-critical changes |
| < 10% | Emergency only changes, incident review |
| 0% | Post-mortem required, reliability sprint |

## Monitoring & Alerting

### SLI Dashboards

| Dashboard | URL | Refresh | Audience |
|-----------|-----|---------|----------|
| Platform SLO Status | [App Insights](#) | 1 min | Engineering |
| Service Health | [Azure Monitor](#) | 5 min | Operations |
| Customer Impact | [Power BI](#) | 15 min | Product |
| Executive Summary | [Power BI](#) | Daily | Leadership |

### Alert Configuration

| SLI | Threshold | Duration | Severity | Channel |
|-----|-----------|----------|----------|---------|
| Availability < 99.5% | 5 min | Critical | PagerDuty |
| Latency p95 > 1s | 10 min | High | Slack |
| Error rate > 2% | 5 min | High | Slack + Email |
| Ingestion lag > 5s | 5 min | Medium | Slack |

## SLO Reviews

### Weekly Review

| Metric | Target | Actual | Trend | Action |
|--------|--------|--------|-------|--------|
| Availability | 99.9% | 99.95% | ↑ | Maintain |
| Latency | < 500ms | 320ms | → | Monitor |
| Error Rate | < 1% | 0.3% | ↓ | Good |
| Incidents | < 2 | 1 | ↓ | Review |

### Monthly Review

- Error budget consumption analysis
- Incident impact assessment
- SLO target adjustments
- Reliability improvements prioritization

### Quarterly Business Review

- SLO achievement vs business impact
- Customer satisfaction correlation
- Investment in reliability
- SLO target recalibration

## Reliability Improvements

### Current Initiatives

| Initiative | Impact | Status | ETA |
|------------|--------|--------|-----|
| Circuit breaker implementation | Reduce error rate | In progress | Q4 2024 |
| Database connection pooling | Improve latency | Planning | Q1 2025 |
| Multi-region deployment | Increase availability | Research | Q2 2025 |
| Chaos engineering | Validate resilience | Planning | Q1 2025 |

### Completed Improvements

| Improvement | Date | Before | After | Impact |
|-------------|------|--------|-------|--------|
| Added caching layer | 2024-09 | 600ms p95 | 320ms p95 | 47% latency reduction |
| Implemented retry logic | 2024-08 | 1.5% errors | 0.3% errors | 80% error reduction |
| Database indexing | 2024-07 | 150ms p95 | 50ms p95 | 67% query improvement |

## SLA Commitments

### External SLAs

| Customer Tier | Availability SLA | Response Time SLA | Credits |
|--------------|------------------|-------------------|---------|
| Enterprise | 99.9% | < 1s p95 | 10% per 0.1% below |
| Plus | 99.5% | < 2s p95 | 5% per 0.1% below |
| Starter | 99% | Best effort | None |
| Free | None | Best effort | None |

### SLA Violations

| Date | Duration | SLA Breached | Impact | Credits Issued |
|------|----------|--------------|--------|----------------|
| None in last 90 days | - | - | - | - |

## Reporting

### Internal Reports

| Report | Frequency | Audience | Contents |
|--------|-----------|----------|----------|
| SLO Status | Real-time | Engineering | Live metrics |
| Weekly Reliability | Weekly | Platform team | Trends, incidents |
| Monthly SLA | Monthly | Leadership | Achievement, credits |
| Quarterly Review | Quarterly | Executive | Strategy, investment |

### Customer Reports

| Report | Frequency | Access | Contents |
|--------|-----------|--------|----------|
| Status Page | Real-time | Public | Current status |
| Incident Reports | As needed | Affected customers | RCA, remediation |
| Monthly Uptime | Monthly | Enterprise | SLA achievement |

## Cross-References

- [Monitoring](82_Ops_Observability) — Metrics collection
- [Runbooks](83_Ops_Runbooks) — Incident response
- [Requirements NFR](30_Requirements_FR_and_NFR) — Performance targets
- [Incident Response](86_Oncall_Escalation) — Escalation for SLA breaches


---
← **Back:** [83_Ops_Runbooks](83_Ops_Runbooks)
↑ **Up:** [Home](Home)
→ **Next:** [85_Backup_DR_BC](85_Backup_DR_BC)
