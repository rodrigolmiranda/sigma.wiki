# Runbook: Cost Spike

> **Status:** Active
> **Owner:** Operations Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Symptom | Cause | Mitigation |
|---------|-------|-----------|
| Unexpected vector cost | Excess queries | Introduce caching TTL |
| High egress | Broadcast spike | Rate limit + batching |


---
← **Back:** [98_ADR_Index](98_ADR_Index)
↑ **Up:** [Home](Home)
→ **Next:** [Runbook: Ingest Lag](104_Runbook_Ingest_Lag)
