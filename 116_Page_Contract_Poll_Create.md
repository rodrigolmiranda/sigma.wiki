# Page Contract: Poll Create

Purpose: Create multi-platform poll.

## UI Components

* Question input (required 10..240 chars)
* Options list (1..10 unique)
* Platform selector
* Submit (disabled until valid)

## Validation

| Rule | Enforcement |
|------|-------------|
| Unique options case-insensitive | Server + client |
| Max active polls / tenant (20) | Server (config) |

## Events

Emits `poll.created`.


---
← **Back:** [Page Contract: Guardian Queue](115_Page_Contract_Guardian_Queue)
↑ **Up:** [Home](Home)
→ **Next:** [Vision Manifesto](117_Vision_Manifesto)
