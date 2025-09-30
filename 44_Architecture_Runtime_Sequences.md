# 44_Architecture_Runtime_Sequences

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Technical sequence diagrams for critical runtime workflows including authentication, message ingestion, poll lifecycle, and guardian moderation. (Key Flows)

```mermaid
sequenceDiagram
    participant Platform
    participant Webhook
    participant IngestWorker
    participant DB
    participant Guardian
    Platform->>Webhook: Message
    Webhook->>IngestWorker: Normalized payload
    IngestWorker->>DB: Persist message
    IngestWorker-->>Guardian: message.ingested event
```

Additional flows: poll vote, guardian flag, Ask‑DB answer, broadcast dispatch.


---
← **Back:** [43_Architecture_Deployment](43_Architecture_Deployment)
↑ **Up:** [Home](Home)
→ **Next:** [API Schema Evolution](45_API_Schema_Evolution)
