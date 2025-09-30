# Analytics Events Mapping

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Source Event | Transformation | Target Table.Field |
|--------------|---------------|--------------------|
| message.ingested | Count per tenant/day | metrics_daily.messages |
| poll.vote.recorded | Unique voter aggregation | poll_metrics.engagement_rate |
| guardian.flag.raised + guardian.flag.resolved | Duration calculation | guardian_metrics.triage_time_ms |
| askdb.answer.produced | Latency stats | rag_metrics.latency_ms |


---
← **Back:** [State Transitions](53_State_Transitions)
↑ **Up:** [Home](Home)
→ **Next:** [KPI ↔ Metric Mapping](55_KPI_Metric_Mapping)
