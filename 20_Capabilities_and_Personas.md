# 20_Capabilities_and_Personas

> **Status:** Draft
> **Owner:** Product Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Business Capabilities

### Core Capabilities (Phase 1)

| Capability | Description | Modules | Value Stream |
|------------|-------------|---------|--------------|
| Multi-Platform Integration | Connect and normalize chat platforms | Connectors | Data Collection |
| Engagement Analytics | Unified metrics across platforms | Analytics, Dashboard | Insights |
| Lightweight Polling | Cross-platform polls without migration | Polls | Engagement |
| Safety Moderation | AI-assisted content flagging and triage | Guardian | Trust & Safety |
| User Management | Roles, permissions, multi-tenancy | Admin | Platform |

### Advanced Capabilities (Phase 2)

| Capability | Description | Modules | Value Stream |
|------------|-------------|---------|--------------|
| Knowledge Augmentation | RAG-based Q&A with citations | Ask-DB | Intelligence |
| Multi-Platform Broadcasting | Coordinated messaging across channels | Broadcasts | Communication |
| Advanced Analytics | Custom reports, cohort analysis | Analytics Pro | Deep Insights |
| ML Classification | Automated content categorization | Guardian ML | Automation |

## Personas

### Primary Personas

#### Community Manager
**Role:** Primary platform user managing community health

| Aspect | Details |
|--------|---------|
| **Goals** | Healthy engagement, quick insight into participation patterns |
| **Pain Points** | Fragmented platform metrics, manual poll coordination |
| **Success Metrics** | Higher poll participation, reduced moderation overhead |
| **Key Features** | Dashboard, Polls, Guardian Queue (overview), Broadcasts |
| **RBAC Role** | Admin or Owner |
| **Frequency** | Daily use |

#### Moderator
**Role:** Content safety and policy enforcement

| Aspect | Details |
|--------|---------|
| **Goals** | Rapid flag triage, consistent policy enforcement |
| **Pain Points** | Noise vs real violations, context switching between platforms |
| **Success Metrics** | High triage throughput, low false positives |
| **Key Features** | Guardian Queue, Rule Management, Violation Analytics |
| **RBAC Role** | Moderator |
| **Frequency** | Multiple times daily |

#### Educator/Facilitator
**Role:** Learning community orchestration

| Aspect | Details |
|--------|---------|
| **Goals** | Gauge learning cohort interaction without LMS overhead |
| **Pain Points** | Hard to measure engagement across multiple channels |
| **Success Metrics** | Poll participation rates, sentiment signals |
| **Key Features** | Poll Creation, Engagement Dashboard, Ask-DB |
| **RBAC Role** | Admin or Moderator |
| **Frequency** | Weekly |

### Secondary Personas

#### Analyst
**Role:** Data extraction and reporting

| Aspect | Details |
|--------|---------|
| **Goals** | Extract actionable metrics and trend analysis |
| **Pain Points** | Raw exports, manual reconciliation |
| **Success Metrics** | Clear comparisons, segment breakdowns |
| **Key Features** | Analytics Dashboards, Metrics Exports, Custom Reports |
| **RBAC Role** | Analyst |
| **Frequency** | Weekly/Monthly |

#### Enterprise IT Administrator
**Role:** Platform administration and compliance (Phase 3)

| Aspect | Details |
|--------|---------|
| **Goals** | Compliance, security posture, integration oversight |
| **Pain Points** | Audit requirements, data residency |
| **Success Metrics** | Clean audit reports, zero security incidents |
| **Key Features** | Audit Logs, Role Management, Retention Settings |
| **RBAC Role** | Owner |
| **Frequency** | As needed |

## Jobs To Be Done (JTBD)

### Core Jobs

1. **Monitor Community Health**
   - When: I need to understand if the community is active this week
   - Want: A consolidated engagement snapshot
   - So that: I can decide if intervention (poll, broadcast) is needed
   - Metric: Time to insight < 2 minutes

2. **Ensure Content Safety**
   - When: A potentially harmful message appears
   - Want: An automated flag with rich context
   - So that: I can quickly adjudicate without platform hopping
   - Metric: Mean triage time < 4 hours

3. **Drive Engagement**
   - When: I need to solicit quick feedback
   - Want: To launch a cross-platform poll
   - So that: I can drive participation frictionlessly
   - Metric: Poll participation > 25%

4. **Answer Knowledge Gaps**
   - When: I want to validate knowledge gaps
   - Want: To query the corpus of curated sources
   - So that: I can guide future content or moderation focus
   - Metric: Answer adoption rate > 70%

## Capability-Persona Mapping

| Capability | Community Manager | Moderator | Educator | Analyst | IT Admin |
|------------|------------------|-----------|----------|---------|----------|
| Multi-Platform Integration | Primary | Secondary | Primary | View | Config |
| Engagement Analytics | Primary | - | Primary | Primary | View |
| Lightweight Polling | Primary | - | Primary | View | - |
| Safety Moderation | Secondary | Primary | Secondary | View | Config |
| Knowledge Augmentation | Primary | - | Primary | Secondary | - |
| Broadcasting | Primary | Review | Secondary | - | - |
| User Management | Config | - | - | - | Primary |

## Forces Analysis

### Driving Forces (Push/Pull)
- **Push:** Fragmented analytics, manual poll duplication, safety concerns
- **Pull:** Unified actionable view, one-click engagement, automated moderation

### Restraining Forces (Anxiety/Habit)
- **Anxiety:** Data privacy concerns, vendor lock-in fears, cost scaling
- **Habit:** Native platform dashboards, existing workflows

## Success Indicators by Persona

| Persona | Adoption Indicator | Engagement Indicator | Value Indicator |
|---------|-------------------|---------------------|-----------------|
| Community Manager | Connects 2+ platforms | Daily dashboard views | Poll creation weekly |
| Moderator | Triages 10+ flags/week | <4h response time | Violation rate decrease |
| Educator | Creates cohort polls | 25%+ response rate | Sentiment improvement |
| Analyst | Exports reports weekly | Custom dashboard creation | Insight sharing |

## Cross-References

- [Business Overview](10_Business_Overview) — Strategic context
- [Portal Sitemaps](97_Portal_GA_Sitemap) — Feature implementation
- [RBAC Access Model](93_RBAC_Access_Model) — Permission mapping
- [Testing Strategy](90_Testing_Strategy) — Persona-based testing



---
← **Back:** [Impact Matrix](19_Impact_Matrix)
↑ **Up:** [Home](Home)
→ **Next:** [Global Admin Page: Plans Catalog](22_GA_Plans_Catalog)
