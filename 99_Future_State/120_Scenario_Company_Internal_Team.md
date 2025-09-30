# Scenario: Company Internal Team (Remote Startup)

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** TO-BE (Future State)

## Scenario Overview

**Persona:** Sarah - CTO at Remote Tech Startup
**Platforms:** Slack (company-wide) + Telegram (dev team) + Discord (design team)
**Team size:** 45 employees across 6 teams
**Goal:** Stop fragmentation chaos. One dashboard for all teams. Catch burnout before it's too late.

---

## The Problem (Month 1 - Before SIGMA)

Sarah's reality:
- **12 Slack channels** (general, eng, product, sales, support, random, etc.)
- **Dev team on Telegram** (they prefer it for code discussions)
- **Design team on Discord** (they started it, now everyone uses it)
- **HR announcements on Slack** (official stuff)

**Daily routine:**
- Switch between Slack, Telegram, Discord 50+ times
- Miss critical info regularly
- No idea what's happening across teams
- Someone solved AWS billing bug last month → Can't find where

**Last quarter:**
- 2 developers quit (burnt out)
- Sarah only found out on resignation day
- Exit survey: "Felt overwhelmed for months, nobody noticed"
- Cost: $100k to replace ($50k each)

---

## Week 1: SIGMA Setup

Sarah connects all platforms (5 minutes total):
1. Add SIGMA to Slack workspace
2. Add bot to Telegram dev group
3. Connect Discord server
4. Done.

**First dashboard view:**

```
📊 Company Overview (Last 7 Days)

Team Activity:
• Engineering: 892 messages (↑15%)  😊 Mood: Positive
• Product: 234 messages (↓8%)      😐 Mood: Neutral
• Design: 445 messages (↑22%)      😊 Mood: Positive
• Sales: 189 messages (→0%)        😐 Mood: Neutral
• Support: 567 messages (↑35%)     😤 Mood: Frustrated ⚠️
• Marketing: 123 messages (↓12%)   😐 Mood: Neutral

🚨 Attention Needed:
• Support team sentiment dropped 30% this week
• Product team activity down (vacation or problem?)
• 3 engineers silent for 3+ days

Top Topics Cross-Team:
1. "new feature launch" (mentioned 45 times)
2. "customer bug" (mentioned 32 times, negative sentiment)
3. "hiring" (mentioned 28 times)
```

**Immediate insight:** Support team is frustrated. Investigate.

---

## Week 2: Early Burnout Detection

Monday morning, Sarah gets alert:

```
⚠️ Burnout Risk Alert

@alex.dev (Senior Engineer)
Sentiment trend: 😊→😐→😤 (dropped 40% over 2 weeks)

Signals:
• Messages dropped 60% (was 50/week → now 20/week)
• Response time increased 3x (2 hours → 6 hours)
• Recent messages show frustration keywords:
  "stuck", "too much", "can't keep up" (5 occurrences)
• Working odd hours (messages at 1am, 3am last 4 days)

Recommendation: 1-on-1 check-in with Alex
```

**Sarah's action:**
1. Checks Alex's recent messages (SIGMA highlights key moments)
2. Sees: Alex struggling with new microservices project
3. Books 1-on-1 for next day
4. Conversation reveals: Alex overwhelmed, unclear requirements
5. Sarah adjusts scope, adds support
6. Week 3: Alex's sentiment recovers, messages return to normal

**Impact:** Caught burnout 4-6 weeks early (vs waiting for resignation)

---

## Week 4: Knowledge Capture

In Telegram dev group, someone solves AWS billing spike:

```
@mike.dev: Finally fixed the AWS bill spike!
Problem: Lambda cold starts causing excess invocations.

Solution:
1. Set reserved concurrency (limit max concurrent)
2. Add provisioned concurrency for critical functions
3. Implement exponential backoff on retries
4. Result: Bill dropped from $4,200 to $800/month

[Code snippet attached]

Reactions: 👍 28  🔥 15  ❤️ 9
```

**SIGMA detects:** 52 reactions, high-value technical content

**Notification to Sarah:**
```
📌 Content Worth Saving

Mike's AWS billing solution got 52 reactions.
This looks important.

Suggested actions:
• Save to company wiki (Notion)
• Create Confluence article
• Add to Engineering Handbook

[Save to Notion] [Create Article] [Dismiss]
```

Sarah clicks **"Save to Notion"**

**Result:**
1. SIGMA auto-creates Notion page with formatted content
2. Tagged: #aws #lambda #cost-optimization
3. Added to RAG knowledge base
4. Next time someone asks about AWS costs → AI answers with Mike's solution

**3 months later:** New engineer asks "How do we control AWS costs?"
- SIGMA AI responds with Mike's solution in 3 seconds
- No need to bother Mike or Sarah
- Knowledge persisted forever

---

## Week 6: Multi-Platform Problem Solving

**Support team** (on Slack): "Customer X can't log in"
**Engineering** (on Telegram): "Auth service latency spike detected"
**Design** (on Discord): "Anyone else seeing login issues?"

**Before SIGMA:** Each team siloed, no one connects the dots

**With SIGMA:**
Dashboard shows:
```
🔗 Cross-Team Pattern Detected

Topic: "login" mentioned 18 times in last hour
Platforms: Slack (Support), Telegram (Eng), Discord (Design)

Timeline:
10:15am: Support reports login issues
10:22am: Engineering sees auth service latency
10:31am: Design team can't log into staging

Analysis: Likely auth service outage affecting all teams

Recommendation: Alert engineering lead, create incident
```

**Sarah's action:**
1. Sees alert, escalates to incident
2. Engineering finds database connection pool exhaustion
3. Fix deployed in 45 minutes
4. All teams notified via SIGMA broadcast

**Impact:**
- Detected cross-team issue in 15 minutes (vs 2+ hours of confusion)
- Reduced MTTR (mean time to resolution) by 70%

---

## Month 3: Living Knowledge Base Results

Sarah's SIGMA dashboard:

```
📚 Company Knowledge Base

Total Sources: 234
• 89 promoted solutions (Slack, Telegram, Discord)
• 45 Notion pages (auto-synced)
• 67 Confluence articles (auto-synced)
• 33 GitHub wiki pages (auto-synced)

AI Answer Rate: 58%
(58% of questions auto-answered)

Time Saved:
• Engineering: 15 hours/week (repeat questions eliminated)
• Support: 22 hours/week (technical answers automated)
• Onboarding: 40% faster (new hires get instant answers)

Top Cited Knowledge:
1. "AWS Cost Optimization Guide" (Mike's solution) - 47 citations
2. "Debugging Production Issues Checklist" - 38 citations
3. "Customer Onboarding Flow" - 31 citations
```

---

## Month 6: Sentiment Tracking Impact

**Quarterly review:**

| Metric | Before SIGMA | With SIGMA | Improvement |
|--------|--------------|------------|-------------|
| Employee Burnout (resignations) | 2 per quarter | 0 this quarter | 100% reduction |
| Average sentiment | Unknown | 😊 72% positive | Visible + actionable |
| MTTR (incident response) | 3.2 hours | 1.1 hours | 66% faster |
| Knowledge reuse | 0% (lost in chat) | 58% (AI-answered) | Massive gain |
| Onboarding time | 4 weeks | 2.4 weeks | 40% faster |
| Cross-team visibility | 0 (fragmented) | 100% (unified) | Game changer |

**Financial impact:**
- Saved 2 developer replacements: $100k
- Time saved (15+22 hrs/week × $50/hr × 26 weeks): $48,100
- Faster incident response (saved downtime): $30k estimate
- SIGMA cost (6 months): $234 ($39/mo)
- **ROI:** 761x return

---

## Technical Implementation

### Sentiment Tracking Across Platforms

```mermaid
graph TB
    Slack[Slack Messages] -->|Stream| Sentiment
    Telegram[Telegram Messages] -->|Stream| Sentiment
    Discord[Discord Messages] -->|Stream| Sentiment

    Sentiment[Sentiment Analyzer] -->|Score -1 to +1| Dashboard
    Sentiment -->|Trends| Alerts

    Alerts[Alert Engine] -->|Burnout risk| Sarah
    Alerts -->|Team mood drop| Sarah
    Alerts -->|Cross-team patterns| Sarah

    Dashboard[Unified Dashboard] -->|Visualize| Sarah
```

---

## Key Features Used

| Feature | Use Case | Impact |
|---------|----------|--------|
| **Multi-Platform Dashboard** | See all teams (Slack + Telegram + Discord) in one place | Saved 2 hours/day switching apps |
| **Sentiment Analysis** | Early burnout detection (Alex), team mood tracking | Prevented 2 resignations ($100k saved) |
| **Living RAG** | Promoted solutions (Mike's AWS fix) → permanent knowledge | 58% questions auto-answered |
| **Cross-Team Pattern Detection** | Connected "login issues" across 3 teams → faster incident response | 66% faster MTTR |
| **Engagement Analytics** | Who's active, who's silent (proactive check-ins) | Caught 3 at-risk employees early |
| **Broadcasts** | Company announcements sent to all platforms at once | Saved 30 min per announcement |

---

## Real Conversations (Mockups)

### Sarah's Dashboard:
```
┌─────────────────────────────────────────────────────┐
│ 🏢 Company Overview                                 │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Team Sentiment (Last 7 Days):                      │
│  ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━  │
│  Engineering   😊 ████████░░ 78%                    │
│  Product       😐 █████░░░░░ 52%                    │
│  Design        😊 █████████░ 85%                    │
│  Sales         😐 ██████░░░░ 58%                    │
│  Support       😤 ███░░░░░░░ 32% ⚠️                 │
│  Marketing     😐 ████░░░░░░ 45%                    │
│                                                     │
│  🚨 Alerts (3):                                     │
│  • Support sentiment dropped 30% this week          │
│  • @alex.dev showing burnout signals               │
│  • Cross-team issue: "login" pattern detected      │
│                                                     │
│  [View Details] [Export Report]                    │
└─────────────────────────────────────────────────────┘
```

---

### AI Answer (Notion Integration):
```
Slack #engineering:

@newbie: How do we reduce AWS Lambda costs?

🤖 SIGMA Bot (replied in 4.1s):
Based on Mike's solution from 3 months ago:

**AWS Lambda Cost Optimization:**
1. Set reserved concurrency limits
2. Add provisioned concurrency for critical functions
3. Implement exponential backoff on retries
4. Expected result: 70-80% cost reduction

📚 Full guide: [Notion: AWS Cost Optimization]
👤 Original author: @mike.dev

Was this helpful? 👍 | 👎 | 💬 Ask follow-up
```

---

## Lessons Learned

1. **Multi-platform fragmentation is expensive**
   - Hidden cost: 2 hours/day context switching
   - Sarah saved 12 hours/week just from unified dashboard

2. **Sentiment is a leading indicator**
   - Burnout signals appear 4-6 weeks before resignation
   - Catching early saves $50k+ per employee

3. **Knowledge evaporates without capture**
   - Mike's AWS solution would've been lost forever
   - Now cited 47 times (probably saved 47 hours of debugging)

4. **Cross-team patterns are invisible without aggregation**
   - Login issue would've taken 2+ hours to connect the dots
   - SIGMA detected pattern in 15 minutes

5. **AI knowledge base ROI compounds**
   - Month 1: 15% auto-answer rate
   - Month 6: 58% auto-answer rate
   - More promotions → better AI → more time saved

---

← **Back:** [Scenario: Educator Living Knowledge](119_Scenario_Educator_Living_Knowledge)
↑ **Up:** [Home](Home)
→ **Next:** [Scenario: Guardian Moderation with Media](121_Scenario_Guardian_Moderation_Media)