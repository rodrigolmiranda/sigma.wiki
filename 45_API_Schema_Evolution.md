# API Schema Evolution

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


Principles: Backward compatibility, additive changes, deprecation warnings.

## Change Process

1. Propose field / type change via RFC.
2. Add new fields (never repurpose existing).
3. Mark deprecated (GraphQL @deprecated) with timeline.
4. Remove after >= 2 minor versions & zero usage.


---
← **Back:** [44_Architecture_Runtime_Sequences](44_Architecture_Runtime_Sequences)
↑ **Up:** [Home](Home)
→ **Next:** [Contract Testing](46_Contract_Testing)
