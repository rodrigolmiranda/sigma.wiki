# Event Catalog

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Canonical domain & integration events. All names lowercase.dotted.

| Event | Phase | Producer | Purpose | Key Fields (excerpt) | Consumers |
|-------|-------|----------|---------|----------------------|-----------|
| message.ingested | 1 | Ingest Worker | Persist normalized message | messageId, platform, tenantId, ts | Analytics, Guardian |
| poll.created | 1 | API | New poll created | pollId, tenantId, ts | Analytics |
| poll.vote.recorded | 1 | API | Vote recorded | pollId, optionId, voterHash, ts | Analytics |
| guardian.flag.raised | 1 | Guardian Pipeline | Potential violation | violationId, severity, ruleId | Guardian Queue, Analytics |
| guardian.flag.resolved | 1 | Guardian Queue | Flag triaged | violationId, resolution, ts | Analytics |
| askdb.question.asked | 2 | API | RAG question issued | questionId, tenantId | Retrieval Orchestrator |
| askdb.answer.produced | 2 | Retrieval Orchestrator | Answer ready | questionId, latencyMs | Analytics |
| broadcast.dispatched | 2 | Broadcast Service | Outbound fan-out initiated | broadcastId, platforms[] | Analytics |
| broadcast.delivery.result | 2 | Platform Adapter | Per-platform status | broadcastId, platform, status | Analytics |

## Event Conventions

* Immutable payloads (no mutation after publish).
* Timestamps in ISO 8601 UTC.
* Sensitive fields hashed or redacted before emission.

## Cross-References

- [Traceability Matrix](91_Traceability_Matrix) — Event to workflow mapping
- [Domain Bounded Contexts](50_Domain_Bounded_Contexts) — Domain events
- [Integrations Catalogue](62_Integrations_Catalogue) — Integration events
- [Architecture Runtime Sequences](44_Architecture_Runtime_Sequences) — Event flows


---
← **Back:** [KPI ↔ Metric Mapping](55_KPI_Metric_Mapping)
↑ **Up:** [Home](Home)
→ **Next:** [ER Diagram (Logical)](60_Data_Logical_Model)
