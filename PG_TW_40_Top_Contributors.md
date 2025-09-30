# Tenant Workspace Page: Top Contributors & Rankings

> **Status:** Draft
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** AS-IS

| Field | Value |
|-------|-------|
| Spec Version | 1.0.0 |
| Status | Draft |
| Last Updated | 2025-09-30 |
| Owner | Product Analytics |
| Page ID | PG:TW:04.0 |

## Purpose

Show rankings, leaderboards, and "member of the week" to understand who's driving engagement. Competitive parity with MyGroupMetrics + actionable insights for community managers.

**Key value:**
- Identify top contributors to reward/recognize
- Spot inactive members who need re-engagement
- Understand engagement patterns over time
- Celebrate wins (show appreciation, boost morale)

---

## User Journey

```mermaid
graph TB
    START[Owner opens Top Contributors] --> VIEW[View current rankings]

    VIEW --> FILTER{Apply filters?}
    FILTER -->|Time period| PERIOD[Last 7/30/90 days]
    FILTER -->|Platform| PLATFORM[Telegram/WhatsApp/All]
    FILTER -->|Metric| METRIC[Messages/Reactions/Engagement score]

    PERIOD --> DISPLAY
    PLATFORM --> DISPLAY
    METRIC --> DISPLAY[Display leaderboard]

    DISPLAY --> ACTION{Take action?}

    ACTION -->|Recognize| RECOGNIZE[Send thank-you broadcast]
    ACTION -->|Re-engage| REENGAGE[Message inactive members]
    ACTION -->|Export| EXPORT[Download CSV for rewards]
    ACTION -->|Share| SHARE[Post 'Member of Week' announcement]
    ACTION -->|Compare| COMPARE[View trends over time]

    COMPARE --> INSIGHTS[Identify patterns]
    INSIGHTS --> DECISIONS[Make decisions: rewards, content, moderation]
```

---

## Data Sources

| Source ID | Type | Fields (key) | Class | PII | Notes |
|-----------|------|--------------|-------|-----|-------|
| SQLV:vw_contributor_rankings | View | user_hash, messages_count, reactions_received, engagement_score, rank | Confidential | Y (hashed) | Pre-aggregated |
| SQLV:vw_engagement_trends | View | user_hash, week, engagement_score, rank_change | Confidential | Y (hashed) | Week-over-week |
| GQL:GetTopContributors | GraphQL | [{userHash, displayName, avatar, metrics, rank}] | Confidential | Y | With display names |

---

## UI Elements

| UI ID | Type | Binds To | Shape (excerpt) | Privacy/PII | Notes |
|-------|------|----------|-----------------|-------------|-------|
| UI:TW:04.0:01 | Period Selector | timePeriod | ['7d', '30d', '90d', 'all'] | N/A | Dropdown |
| UI:TW:04.0:02 | Platform Filter | platforms | ['all', 'telegram', 'whatsapp'] | N/A | Multi-select |
| UI:TW:04.0:03 | Metric Toggle | sortBy | ['messages', 'reactions', 'engagement'] | N/A | Radio buttons |
| UI:TW:04.0:04 | Leaderboard Table | contributors | [{rank, user, metrics, trend}] | Hashed user IDs | Virtual scroll |
| UI:TW:04.0:05 | Member of Week Card | topUser | {name, avatar, stats} | Hashed | Hero section |
| UI:TW:04.0:06 | Trends Chart | trendsData | [{week, user, score}] | Hashed | Line chart |
| UI:TW:04.0:07 | Inactive Members List | inactiveUsers | [{name, lastSeen, messagesCount}] | Hashed | Collapsible section |
| UI:TW:04.0:08 | Export Button | - | - | N/A | CSV download |

---

## Page Layout (Wireframe)

```
┌─────────────────────────────────────────────────────────────────────┐
│ Top Contributors & Rankings                             [Export CSV] │
├─────────────────────────────────────────────────────────────────────┤
│                                                                       │
│ ┌─────────────────────────────────────────────────────────────────┐ │
│ │ 🏆 Member of the Week                      ← UI:TW:04.0:05     │ │
│ │                                                                  │ │
│ │   [Avatar]   Maria Silva                                        │ │
│ │              @maria_dev                                         │ │
│ │                                                                  │ │
│ │   📊 This week:                                                 │ │
│ │   • 127 messages sent (+45 vs last week)                       │ │
│ │   • 234 reactions received                                     │ │
│ │   • 🔥 Engagement score: 98/100                                │ │
│ │                                                                  │ │
│ │   [Send Recognition Message] [Post Announcement]                │ │
│ └─────────────────────────────────────────────────────────────────┘ │
│                                                                       │
│ ───────────── Filters ──────────────                                 │
│                                                                       │
│ Time period: [Last 7 days ▾]  Platform: [All ▾]  Sort by: ( ) Messages ( ) Reactions (•) Engagement Score
│                                                                       │
│ ───────────── Leaderboard ─────────────                             │
│                                                                       │
│ ┌─────┬─────────────┬──────────┬───────────┬────────┬───────────┐  │
│ │ Rank│ Member      │ Messages │ Reactions │ Engage │ Trend     │  │
│ ├─────┼─────────────┼──────────┼───────────┼────────┼───────────┤  │
│ │ 🥇1 │ Maria Silva │ 127      │ 234       │ 98     │ ↗️ +12    │  │
│ │    │ @maria_dev  │          │           │        │           │  │
│ ├─────┼─────────────┼──────────┼───────────┼────────┼───────────┤  │
│ │ 🥈2 │ Pedro Costa │ 98       │ 187       │ 87     │ → 0       │  │
│ │    │ @pedro_back │          │           │        │           │  │
│ ├─────┼─────────────┼──────────┼───────────┼────────┼───────────┤  │
│ │ 🥉3 │ Ana Santos  │ 76       │ 156       │ 81     │ ↘️ -5     │  │
│ │    │ @ana_design │          │           │        │           │  │
│ ├─────┼─────────────┼──────────┼───────────┼────────┼───────────┤  │
│ │  4  │ João Silva  │ 65       │ 134       │ 75     │ ↗️ +8     │  │
│ ├─────┼─────────────┼──────────┼───────────┼────────┼───────────┤  │
│ │  5  │ Carla Lima  │ 54       │ 112       │ 69     │ ↗️ +3     │  │
│ ├─────┼─────────────┼──────────┼───────────┼────────┼───────────┤  │
│ │ ... │ ...         │ ...      │ ...       │ ...    │ ...       │  │
│ └─────┴─────────────┴──────────┴───────────┴────────┴───────────┘  │
│                                                                       │
│ Showing 1-10 of 156 members · [Load more]                           │
│                                                                       │
│ ───────────── Engagement Trends ─────────────                       │
│                                                                       │
│ ┌─────────────────────────────────────────────────────────────────┐ │
│ │ Engagement Score Over Time (Top 5)      ← UI:TW:04.0:06         │ │
│ │                                                                  │ │
│ │ 100 ┤                           ╭─ Maria                        │ │
│ │  90 ┤                     ╭────╯                                │ │
│ │  80 ┤            ╭───────╯  ╭─── Pedro                          │ │
│ │  70 ┤      ╭────╯     ╭────╯                                    │ │
│ │  60 ┤ ╭───╯    ╭─────╯                                          │ │
│ │  50 ┤╯        ╯                                                 │ │
│ │     └────┬────┬────┬────┬────┬────┬────┬                       │ │
│ │         W1   W2   W3   W4   W5   W6   W7                       │ │
│ └─────────────────────────────────────────────────────────────────┘ │
│                                                                       │
│ ───────────── Inactive Members ─────────────                        │
│                                                                       │
│ ▼ Members at risk (15) — Last seen >7 days     ← UI:TW:04.0:07     │
│                                                                       │
│ • Roberto Alves (@roberto) — Last seen 9 days ago · 3 messages      │
│ • Fernanda Costa (@fer) — Last seen 12 days ago · 1 message         │
│ • ...                                                                 │
│                                                                       │
│ [Send Re-engagement Message to All]                                  │
│                                                                       │
└───────────────────────────────────────────────────────────────────────┘
```

---

## Ranking Metrics Explained

### Engagement Score Calculation

**Formula:**
```
Engagement Score = (
  messages_sent * 1.0 +
  reactions_received * 0.5 +
  reactions_given * 0.3 +
  replies_received * 0.8 +
  poll_votes * 0.2 +
  questions_answered * 1.5
) / theoretical_max * 100
```

**Why this matters:**
- Not just message count (spammers would rank high)
- Rewards valuable participation (answers to questions = high score)
- Balances quantity (messages) with quality (reactions received)

**Example:**
| Member | Messages | Reactions Rx | Replies Rx | Score | Interpretation |
|--------|----------|--------------|------------|-------|----------------|
| Maria | 127 | 234 | 89 | 98 | Very high quality engagement |
| Spammer | 500 | 2 | 0 | 45 | High volume, low value |
| Lurker | 3 | 45 | 12 | 35 | Occasional but valuable |

### Trend Indicators

| Icon | Meaning | Calculation |
|------|---------|-------------|
| ↗️ +12 | Moving up | Rank improved by 12 positions vs previous period |
| → 0 | Stable | Rank unchanged |
| ↘️ -5 | Moving down | Rank dropped by 5 positions |
| 🚀 NEW | New entry | First time in top 10 |
| ⭐ CONSISTENT | Consistent | In top 10 for 4+ consecutive periods |

---

## Actions & Events

| Action ID | Label | Trigger | Event Emitted | Workflow | Error Codes | Test IDs |
|-----------|-------|---------|---------------|----------|-------------|----------|
| ACT:TW:04.0:01 | Change Time Period | Dropdown | EVT:analytics.period.changed | WF:analytics-refresh | - | TEST:e2e:TW:04.0:period |
| ACT:TW:04.0:02 | Filter by Platform | Multi-select | EVT:analytics.platform.filtered | WF:analytics-refresh | - | TEST:e2e:TW:04.0:platform |
| ACT:TW:04.0:03 | Change Sort Metric | Radio button | EVT:analytics.sort.changed | WF:analytics-refresh | - | TEST:unit:TW:04.0:sort |
| ACT:TW:04.0:04 | Export Rankings CSV | Button | EVT:export.rankings.initiated | WF:export-generate | ERR:EXPORT:0601 | TEST:e2e:TW:04.0:export |
| ACT:TW:04.0:05 | Send Recognition | Button | EVT:broadcast.recognition.initiated | WF:broadcast-compose | ERR:BROAD:0701 | TEST:e2e:TW:04.0:recognize |
| ACT:TW:04.0:06 | Post Member of Week | Button | EVT:announcement.posted | WF:announcement-post | ERR:CONN:0401 | TEST:e2e:TW:04.0:announce |
| ACT:TW:04.0:07 | Re-engage Inactive | Button | EVT:broadcast.reengage.initiated | WF:broadcast-compose | ERR:BROAD:0702 | TEST:e2e:TW:04.0:reengage |

---

## Use Cases & Examples

### Use Case 1: Reward Top Contributors

**Scenario:** Bootcamp instructor wants to give prizes to top 3 students.

**Flow:**
1. Open Top Contributors page
2. Set period: "Last 30 days"
3. Filter: "All platforms"
4. Sort by: "Engagement Score"
5. Export CSV with top 20
6. Award prizes: 1st = $100 Amazon, 2nd = $50, 3rd = $25
7. Click "Post Announcement" → SIGMA posts:
   ```
   🏆 Top Contributors This Month!

   Congratulations to:
   🥇 Maria Silva - 98 engagement score
   🥈 Pedro Costa - 87 engagement score
   🥉 Ana Santos - 81 engagement score

   Thank you for making our community amazing! 🎉
   ```

### Use Case 2: Identify "Rising Stars"

**Scenario:** Community manager wants to recognize new active members.

**Flow:**
1. Open Top Contributors
2. Look for 🚀 NEW badges
3. See: João Silva (rank 4, +8 positions)
4. Click "Send Recognition Message"
5. Personal DM sent: "Hey João! We noticed you've been super active this week. Thank you for your contributions! 🌟"

**Impact:** João feels valued → continues engaging → becomes long-term contributor.

### Use Case 3: Re-engage Inactive Members

**Scenario:** Customer success manager sees 15 VIP customers haven't posted in 7+ days.

**Flow:**
1. Scroll to "Inactive Members" section
2. Click "Send Re-engagement Message to All"
3. SIGMA composes broadcast:
   ```
   Hey [Name]! 👋

   We haven't seen you in the group lately.
   Everything okay?

   Here's what you missed this week:
   • New feature launch: X
   • Hottest discussion: Y
   • Poll results: Z

   Jump back in anytime! We'd love to hear from you.
   ```
4. Send → Track responses

**Impact:** 20-30% of inactive members return.

### Use Case 4: Compare Week-over-Week

**Scenario:** Educator wants to see if engagement is improving.

**Flow:**
1. View "Engagement Trends" chart
2. See: Week 7 average score = 72 (vs Week 6 = 65)
3. Insight: +10% engagement → Content strategy is working!
4. Decision: Continue current approach, reward top contributors

---

## Competitive Comparison (vs MyGroupMetrics)

| Feature | SIGMA | MyGroupMetrics | Advantage |
|---------|-------|----------------|-----------|
| **Top contributors ranking** | ✅ Yes | ✅ Yes | Parity |
| **Engagement score (quality metric)** | ✅ Yes | ❌ No (only message count) | **SIGMA wins** |
| **Week-over-week trends** | ✅ Yes | ⚠️ Limited | **SIGMA wins** |
| **Multi-platform rankings** | ✅ Telegram + WhatsApp combined | ❌ WhatsApp only | **SIGMA wins** |
| **Inactive members detection** | ✅ Yes | ❌ No | **SIGMA wins** |
| **Export rankings CSV** | ✅ Yes | ❌ No | **SIGMA wins** |
| **Member of the Week automation** | ✅ Yes (auto-post) | ⚠️ Manual | **SIGMA wins** |
| **Recognition workflows** | ✅ Yes (one-click broadcasts) | ❌ No | **SIGMA wins** |

**Bottom line:** We match MyGroupMetrics on basics, exceed on quality metrics and actionable workflows.

---

## Privacy & Anonymization

### Default Behavior (Free/Paid Tiers)
- User IDs are **hashed** in database
- Display names shown only to **owners/admins** who have access to group
- Members cannot see leaderboard (only portal users)

### Anonymous Mode (Optional)
Owner can enable "Anonymous leaderboard" in settings:
- Rankings show: "Member #1, Member #2" instead of names
- Useful for: Competitive environments where public rankings create stress

### Data Retention
- Rankings calculated from last 90 days by default
- Historical data available for longer periods (configurable)
- Deleted members removed from rankings within 24 hours

---

## RBAC Hooks

| Scope | Object ID | Permission | Notes |
|-------|-----------|------------|-------|
| Page | PG:TW:04.0 | read | Owner, Admin, Moderator, Analyst |
| Action | ACT:TW:04.0:04 | execute | Owner, Admin, Analyst (export) |
| Action | ACT:TW:04.0:05 | execute | Owner, Admin (send recognition) |
| Action | ACT:TW:04.0:06 | execute | Owner, Admin (post announcement) |
| Action | ACT:TW:04.0:07 | execute | Owner, Admin (re-engage) |

**Note:** Moderators can VIEW rankings but cannot send broadcasts (limited permission).

---

## Dictionary Keys (i18n)

| Key | en-US | pt-BR |
|-----|-------|-------|
| TXT:PG:TW:04.0.title | Top Contributors & Rankings | Top Contribuidores e Rankings |
| TXT:UI:TW:04.0:05.title | Member of the Week | Membro da Semana |
| TXT:UI:TW:04.0:04.col.rank | Rank | Posição |
| TXT:UI:TW:04.0:04.col.member | Member | Membro |
| TXT:UI:TW:04.0:04.col.messages | Messages | Mensagens |
| TXT:UI:TW:04.0:04.col.reactions | Reactions | Reações |
| TXT:UI:TW:04.0:04.col.engagement | Engagement | Engajamento |
| TXT:UI:TW:04.0:04.col.trend | Trend | Tendência |
| TXT:ACT:TW:04.0:05.label | Send Recognition Message | Enviar Mensagem de Reconhecimento |

---

## Test Hooks

| Test ID | Test Type | Scenario | Expected |
|---------|-----------|----------|----------|
| TEST:e2e:TW:04.0:period | E2E | Change from 7d to 30d | Rankings recalculated, trend indicators updated |
| TEST:e2e:TW:04.0:platform | E2E | Filter Telegram only | Only Telegram contributors shown |
| TEST:unit:TW:04.0:sort | Unit | Change sort from messages to engagement | Leaderboard reordered |
| TEST:e2e:TW:04.0:export | E2E | Export CSV | File downloaded with correct data |
| TEST:e2e:TW:04.0:recognize | E2E | Send recognition to top user | Broadcast created, queued |
| TEST:e2e:TW:04.0:announce | E2E | Post member of week | Message posted to all connected groups |
| TEST:e2e:TW:04.0:reengage | E2E | Re-engage inactive members | Broadcast sent to filtered list |
| TEST:perf:TW:04.0:load | Performance | Load 10,000 members | Page renders < 3s, virtual scroll works |

---

## Cross-Links

- **Requirements:** [FR-051](30_Requirements_FR_and_NFR#fr-051) — Analytics dashboard requirement
- **Metrics:** [MET:eng:top-contributor](55_KPI_Metric_Mapping#met-eng-top-contributor) — Ranking calculation
- **Playbook:** [Summary Posts](89f_Playbook_Summary_Posts) — How rankings appear in automated summaries
- **Pricing:** [Pricing Model](17_Pricing_Model) — Which tiers include rankings
- **Competitor:** [Competitor Playbook](13_Competitor_Playbook) — MyGroupMetrics comparison
- **Related Pages:**
  - [Dashboard](PG_TW_32_Dashboard) — Overview KPIs
  - [Engagement Analytics](PG_TW_39_Engagement_Analytics) — Deep engagement metrics

---

← **Back:** [Tenant Workspace Page: Ask Sources](PG_TW_36_Ask_Sources)
↑ **Up:** [Tenant Workspace Sitemap](97_Portal_TW_Sitemap)
→ **Next:** [Tenant Workspace Page: Broadcast Composer](PG_TW_37_Broadcast_Composer)