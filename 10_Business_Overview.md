# 10_Business_Overview

> **Status:** Draft
> **Owner:** Product / Business
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Vision

Deliver a unified, privacy-conscious intelligence and light engagement layer that normalizes multi-platform chat streams, surfaces actionable signals, enables safe participation, and augments group knowledge without locking users into a proprietary chat surface.

## Problem Statement

Communities and educational cohorts operate across fragmented chat platforms creating:
- Visibility gaps across conversations
- Weak safety oversight and moderation
- Low-signal engagement metrics
- Difficulty measuring learning outcomes

## Positioning

For community & learning operators who need insight and safe engagement across Slack/Discord/Telegram, SIGMA is a cross-platform chat intelligence & activation platform that unifies analytics, polls, safety triage, and knowledge queries—without becoming an LMS.

## Value Streams

| Stream | Description | Primary Metrics | Phase |
|--------|-------------|-----------------|-------|
| Multi-Platform Analytics | Unified view across chat platforms | Message volume, active users | 1 |
| Lightweight Engagement | Polls and broadcasts without platform lock-in | Poll engagement rate | 1 |
| Safety & Moderation | AI-assisted content moderation | Mean triage time, violation rate | 1 |
| Knowledge Augmentation | RAG-based Q&A with citations | Answer adoption rate | 2 |
| Revenue Generation | Subscription plans with add-ons | MRR, ARPU, churn rate | 1 |

## Target Market

### Ideal Customer Profiles (ICPs)

| Segment | Size | Geography | Key Needs | ARPU Target |
|---------|------|-----------|-----------|-------------|
| Educators/Professors | 50-500 members | AU/BR first | Engagement tracking, safety | $19-39 |
| Bootcamps & EdTech | Multiple cohorts | Global | Cohort analytics, scalability | $39-99 |
| SMB Communities | 100-1000 members | English markets | Community insights, moderation | $29-49 |
| Enterprise (Future) | 1000+ members | Global | Compliance, SSO, SLAs | $500+ |

## Business Model

### Subscription Tiers

| Plan | Price/mo | Groups | Messages | Features |
|------|----------|--------|----------|----------|
| Free | $0 | 1 | 5k | Basic analytics |
| Nano | $9 | 2 | 20k | + Polls |
| Starter | $19 | 5 | 50k | + Guardian basic |
| Plus | $39 | 10 | 100k | + Integrations |
| Enterprise | Custom | Unlimited | Custom | + SSO, SLA, DPA |

### Add-ons

| Add-on | Price | Value Proposition |
|--------|-------|-------------------|
| Guardian Pro | $10/mo | ML-powered moderation |
| Ask-DB | $10/mo | Knowledge Q&A with citations |
| YouTube Live | $10/hr | Stream moderation |
| Broadcasts | $10/mo | Multi-platform messaging |

### Retention Multipliers

| Period | Multiplier | Effective Discount |
|--------|------------|-------------------|
| 14 days | 0.9x | 10% |
| 30 days | 1.0x | 0% |
| 60 days | 1.15x | -15% premium |
| 90 days | 1.25x | -25% premium |
| 180 days | 1.35x | -35% premium |
| 365 days | 1.5x | -50% premium |

## Key Performance Indicators

### North Star Metrics

| Metric | Definition | Current | Target Q1 | Target Q4 |
|--------|------------|---------|-----------|-----------|
| Weekly Active Tenants | Tenants w/ ≥1 meaningful event | TBD | 50 | 200 |
| Net Revenue Retention | (Expansion - Churn) / Starting MRR | TBD | 100% | 115% |

### Supporting Metrics

| Category | Metric | Target | Owner |
|----------|--------|--------|-------|
| Growth | New signups/week | 20 | Marketing |
| Activation | Connect ≥2 channels | 60% | Product |
| Engagement | Poll engagement rate | 25% | Product |
| Retention | Week-2 retention | 70% | Product |
| Monetization | ARPU | $29 | Business |
| Quality | Mean triage time | <4h | Operations |
| Efficiency | Support tickets/customer | <0.5 | Support |

## Competitive Landscape

### Direct Competitors

| Competitor | Strengths | Weaknesses | Our Differentiation |
|------------|-----------|------------|---------------------|
| Combot (Telegram) | Native integration | Single platform | Multi-platform |
| Community Analytics | Deep analytics | Expensive | Affordable |
| Circle | Community platform | Platform lock-in | Platform-agnostic |

### Indirect Competitors

- Native platform analytics (Slack, Discord)
- Generic survey tools (Typeform, SurveyMonkey)
- LMS platforms (Moodle, Canvas)

## Go-To-Market Strategy

### Phase 1: MVP (AU/BR Focus)
- 20 educator beta customers (50% discount)
- Webinars: "Teach with AI assistants"
- Community newsletter partnerships
- Gumroad/Hotmart distribution

### Phase 2: Growth
- Agency tier for consultants
- Engagement Activation Kit templates
- 3 case studies with measurable uplift
- Referral program launch

### Phase 3: Enterprise
- University departments
- Compliance certifications (SOC2)
- Data residency options
- SSO/SCIM integration

## Financial Projections

| Phase | Infrastructure Cost | Break-even | Target Margin |
|-------|-------------------|------------|---------------|
| Phase 1 | $220/mo | 6-12 customers | 70% |
| Phase 2 | $1,100/mo | 23-24 customers | 75% |
| Phase 3 | $4,000/mo | 1 enterprise or 100 SMB | 85% |

## Strategic Principles

1. **Integrity of Source Context** - Preserve message provenance
2. **Minimize Data Gravity** - Store only necessary data
3. **Observability First** - Instrument before expanding
4. **Progressive Capability** - Core first, add-ons later
5. **Performance Budgeting** - Guardrail complexity early
6. **Privacy by Design** - Hash PII, encrypt at rest

## Non-Goals

- Hosting curricular content or SCORM artifacts
- Replacing native chat UX with alternate client
- Becoming a generic ticketing system
- Building another LMS

## Stakeholders

| Role | Name/Team | Responsibilities |
|------|-----------|------------------|
| Product Owner | Product Team | Vision, roadmap, priorities |
| Technical Lead | Engineering | Architecture, delivery |
| GTM Lead | Marketing | Growth, partnerships |
| Customer Success | Support | Onboarding, retention |



---
← **Back:** [](00_documentation_guide)
↑ **Up:** [Home](Home)
→ **Next:** [Competitor Playbook](13_Competitor_Playbook)
