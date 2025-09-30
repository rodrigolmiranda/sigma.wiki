# Page Contract: Dashboard

> **Status:** Active
> **Owner:** Operations Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


| Field/Widget | Source | Update Interval | Role Visibility | Notes |
|--------------|--------|----------------|-----------------|-------|
| Active Polls Count | polls table | Real-time | All (Viewer limited) | Limit viewer detail |
| Open Flags | guardian_violations | 1m | Moderator+ | Redaction for non-privileged |
| Engagement Trend | metrics_daily | 1h | Admin+/Analyst | Sparkline |

## Actions

None (navigational hub).

## Events Referenced

`poll.created`, `poll.vote.recorded`, `guardian.flag.raised`.


---
← **Back:** [UX Patterns](112_UX_Patterns)
↑ **Up:** [Home](Home)
→ **Next:** [Page Contract: Guardian Queue](115_Page_Contract_Guardian_Queue)
