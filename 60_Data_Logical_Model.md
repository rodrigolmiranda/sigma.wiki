# ER Diagram (Logical)

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


```mermaid
erDiagram
    TENANT ||--o{ USER : has
    TENANT ||--o{ POLL : owns
    POLL ||--o{ POLLOPTION : has
    POLL ||--o{ POLLVOTE : records
    TENANT ||--o{ MESSAGE : streams
    MESSAGE ||--o{ GUARDIANVIOLATION : mayFlag
    KNOWLEDGESOURCE ||--o{ KNOWLEDGECHUNK : contains
    BROADCAST ||--o{ BROADCASTTARGET : targets
    BROADCAST ||--o{ BROADCASTRESULT : yields
```


---
← **Back:** [Event Catalog](57_Event_Catalog)
↑ **Up:** [Home](Home)
→ **Next:** [61_Data_Classification](61_Data_Classification)
