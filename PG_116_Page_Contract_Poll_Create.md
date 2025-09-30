# Page Contract: Poll Create

> **Status:** Active
> **Owner:** Operations Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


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
