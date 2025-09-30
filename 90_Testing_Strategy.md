# 90_Testing_Strategy

> **Status:** Active
> **Owner:** QA Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Defines the testing pyramid, tools, and approach for ensuring quality across the SIGMA platform.

| Layer | Focus | Tools |
|-------|-------|-------|
| Unit | Handlers, utils | xUnit / NUnit |
| Integration | Repositories, GraphQL resolvers | Testcontainers (Postgres) |
| Contract | GraphQL schema snapshots | See [Contract Testing](contract_testing.md) |
| Performance | Ingest & RAG latency | k6 / Azure Load Testing |
| Security | AuthZ bypass, rate limit | Custom harness |

## Test ID Naming Convention

Pattern: `TEST:<type>:<scope>:<slug>`

- **type:** e2e, unit, int (integration), contract, perf, res (resilience)
- **scope:** Portal code (GA/TW) or service name
- **slug:** Descriptive test identifier

## Cross-References

- [Traceability Matrix](91_Traceability_Matrix) — Test coverage mapping
- [Evidence Ledger](92_Evidence_Ledger) — Test execution records
- [Contract Testing](contract_testing) — API contract validation
- [Quality Gates](quality_gates) — Release criteria


---
← **Back:** [Tenant Workspace Page: Data Exports](87_TW_Data_Exports)
↑ **Up:** [Home](Home)
→ **Next:** [91_Traceability_Matrix](91_Traceability_Matrix)
