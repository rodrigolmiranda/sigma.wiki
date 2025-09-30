# 51_Ubiquitous_Language_Glossary

> **Status:** Active
> **Owner:** Product / Engineering
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Defines the common language used across business and technical teams to ensure consistent understanding of domain concepts.

## Domain Terms

### Core Platform

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **Tenant** | An isolated customer account with its own data and settings | Multi-tenancy | "Acme Corp" tenant |
| **Workspace** | The tenant's operational environment | User interface | Tenant workspace portal |
| **Platform** | External chat service | Integration | Slack, Discord, Telegram |
| **Connector** | Integration component for a specific platform | Technical | Slack connector |
| **Channel** | Communication stream within a platform | Platform-specific | #general in Slack |

### Engagement

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **Poll** | Multi-platform question with predefined options | Engagement feature | "Which topic next?" |
| **Vote** | Single user response to a poll | User action | Selected "Option A" |
| **Engagement Rate** | Percentage of eligible users who participated | Metric | 25% voted |
| **Broadcast** | Message sent to multiple platforms simultaneously | Communication | Announcement to all |
| **Reach** | Number of users who received a broadcast | Metric | Reached 500 users |

### Safety & Moderation

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **Guardian** | Content moderation system | Module name | Guardian module |
| **Flag** | Potential content violation | Alert | Flagged for review |
| **Violation** | Confirmed breach of content policy | Moderation | Hate speech violation |
| **Triage** | Review and resolution of flagged content | Workflow | Moderator triage queue |
| **Rule** | Pattern or criteria for content detection | Configuration | Keyword rule |
| **False Positive** | Incorrectly flagged safe content | Quality metric | 5% false positive rate |

### Analytics

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **KPI** | Key Performance Indicator | Business metric | Monthly Active Users |
| **Metric** | Quantifiable measurement | Analytics | Message count |
| **Dimension** | Attribute for data segmentation | Analysis | Platform, time period |
| **Aggregation** | Summarized data calculation | Processing | Daily message totals |
| **Cohort** | Group of users with shared characteristics | Analysis | January signups cohort |

### Knowledge Management

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **Ask-DB** | RAG-based Q&A system | Module name | Ask-DB module |
| **Knowledge Source** | Curated content for Q&A | Configuration | FAQ document |
| **Embedding** | Vector representation of text | Technical | Sentence embedding |
| **Retrieval** | Finding relevant content for a query | Process | Retrieved 5 sources |
| **Citation** | Reference to source material | Response | [Source: FAQ.pdf p.3] |

### Technical

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **Webhook** | HTTP callback for events | Integration | Slack webhook endpoint |
| **Bot** | Automated account for platform integration | Technical | Discord bot |
| **Ingestion** | Process of receiving and storing messages | Pipeline | Message ingestion |
| **Normalization** | Converting to common format | Processing | Normalize message schema |
| **Outbox** | Pattern for reliable event publishing | Architecture | Event outbox table |
| **Aggregate** | Domain object cluster | DDD | Poll aggregate |

### Business & Billing

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **Subscription** | Recurring service agreement | Billing | Plus plan subscription |
| **Plan** | Tier of service with features/limits | Product | Starter plan |
| **Add-on** | Optional paid feature | Billing | Guardian add-on |
| **Overage** | Usage beyond plan limits | Billing | Message overage charge |
| **MRR** | Monthly Recurring Revenue | Finance | $10,000 MRR |
| **Churn** | Customer cancellation rate | Metric | 5% monthly churn |
| **ARPU** | Average Revenue Per User | Metric | $29 ARPU |

### Roles & Permissions

| Term | Definition | Context | Example |
|------|------------|---------|---------|
| **Owner** | Highest privilege tenant role | RBAC | Billing access |
| **Admin** | Full operational access | RBAC | Manage users |
| **Moderator** | Content moderation access | RBAC | Triage queue access |
| **Analyst** | Read-only analytics access | RBAC | View reports |
| **Viewer** | Limited read access | RBAC | Dashboard only |

## Abbreviations & Acronyms

| Acronym | Full Form | Context |
|---------|-----------|---------|
| API | Application Programming Interface | Technical |
| ARPU | Average Revenue Per User | Business |
| DDD | Domain-Driven Design | Architecture |
| FR | Functional Requirement | Requirements |
| GDPR | General Data Protection Regulation | Compliance |
| KPI | Key Performance Indicator | Business |
| LMS | Learning Management System | Domain |
| MRR | Monthly Recurring Revenue | Finance |
| NFR | Non-Functional Requirement | Requirements |
| OIDC | OpenID Connect | Authentication |
| PII | Personally Identifiable Information | Privacy |
| RAG | Retrieval-Augmented Generation | AI/ML |
| RBAC | Role-Based Access Control | Security |
| REST | Representational State Transfer | API |
| RTO | Recovery Time Objective | Operations |
| RPO | Recovery Point Objective | Operations |
| SaaS | Software as a Service | Business model |
| SLA | Service Level Agreement | Operations |
| SSO | Single Sign-On | Authentication |
| TLS | Transport Layer Security | Security |
| UI | User Interface | Frontend |
| UX | User Experience | Design |
| WAF | Web Application Firewall | Security |

## Usage Guidelines

1. **Consistency:** Always use these terms as defined
2. **Context:** Include context when terms might be ambiguous
3. **Updates:** Submit changes through documentation PR
4. **Training:** New team members must review this glossary
5. **Code:** Use these terms in code comments and naming

## Cross-References

- [Domain Bounded Contexts](50_Domain_Bounded_Contexts) — Domain structure
- [Business Overview](10_Business_Overview) — Business context
- [Event Catalog](event_catalog) — Event naming
- [Naming Conventions](96_Naming_Conventions) — Technical naming


---
← **Back:** [Class & Aggregate Diagrams](51_Class_Aggregate_Diagrams)
↑ **Up:** [Home](Home)
→ **Next:** [State Transitions](53_State_Transitions)
