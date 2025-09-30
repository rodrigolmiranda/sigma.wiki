# Playbook: Polling Module

> **Status:** Active
> **Owner:** Operations Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Step | Action | Validation |
|------|--------|-----------|
| 1 | Create poll via GraphQL mutation | Response includes pollId |
| 2 | Vote endpoints exercised | Tally updates; idempotent re-vote |
| 3 | Close poll | Status set; final engagement calc |


---
← **Back:** [Playbook: Guardian Module](109_Playbook_Guardian_Module)
↑ **Up:** [Home](Home)
→ **Next:** [Playbook: RAG (Ask‑DB) Module](111_Playbook_RAG_Module)
