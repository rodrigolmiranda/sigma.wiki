# Runbook: Vector Store Bloat

> **Status:** Active
> **Owner:** Operations Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Symptom | Cause | Action |
|---------|-------|-------|
| Storage growth > plan | Stale embeddings | Run compaction job |
| Latency increase | Oversized index | Rebuild w/ pruning |


---
← **Back:** [Runbook: Queue Saturation](105_Runbook_Queue_Saturation)
↑ **Up:** [Home](Home)
→ **Next:** [Playbook: Broadcasts Module](107_Playbook_Broadcasts)
