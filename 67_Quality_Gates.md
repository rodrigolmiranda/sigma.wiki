# Quality Gates

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Gate | Threshold | Enforcement |
|------|-----------|-------------|
| Lint | 0 errors | CI step |
| Unit Coverage | >= 70% critical paths | Coverage report |
| Performance | p95 ingest < 2s | Load test nightly |
| Security | No high severity vulns | Dependency scan |
| Docs Updated | Affected pages referenced | PR template checkbox |


---
← **Back:** [Governance & Change Control](66_Governance_Change_Control)
↑ **Up:** [Home](Home)
→ **Next:** [RFC Template](69_RFC_Template)
