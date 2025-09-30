# Ops Playbook: Automated Summary Posts

> **Status:** Draft
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** AS-IS

## Purpose

**Simple:** How SIGMA automatically posts daily/weekly/monthly summaries INTO chat groups (not just the portal), driving viral growth and member engagement.

This is a **core MVP feature** that serves dual purposes:
1. **Value for owners:** Keep members informed and engaged with automatic stats
2. **Viral growth for SIGMA:** Free tier shows branding → members click → new customers

---

## How It Works

### Overview

```mermaid
sequenceDiagram
    participant Scheduler
    participant Analytics
    participant SummaryGenerator
    participant TenantConfig
    participant WhatsApp
    participant Telegram

    Scheduler->>TenantConfig: Get tenants with summaries enabled
    TenantConfig-->>Scheduler: List of tenants + preferences

    loop For each tenant
        Scheduler->>Analytics: Fetch engagement metrics
        Analytics-->>Scheduler: Raw data (messages, top users, sentiment, etc.)
        Scheduler->>SummaryGenerator: Generate formatted summary

        alt Has White-label addon
            SummaryGenerator-->>Scheduler: Summary WITHOUT SIGMA branding
        else Free/Standard tier
            SummaryGenerator-->>Scheduler: Summary WITH "Powered by SIGMA" + link
        end

        Scheduler->>WhatsApp: Post summary (if connected)
        Scheduler->>Telegram: Post summary (if connected)
    end
```

### Timing

| Schedule | Default Time | Configurable? | Use Case |
|----------|--------------|---------------|----------|
| **Daily** | 9:00 AM (tenant timezone) | Yes | High-activity communities (bootcamps, events) |
| **Weekly** | Monday 9:00 AM | Yes | Most communities (balanced engagement) |
| **Monthly** | 1st of month, 9:00 AM | Yes | Low-frequency groups (alumni, VIP customers) |

**Note:** Owners can adjust time in Summary Settings page (PG:TW:88).

---

## Summary Content

### What's Included

| Metric | Description | Example | Always Shown? |
|--------|-------------|---------|---------------|
| **Message volume** | Total messages + % change vs previous period | "1,247 messages (+15% vs last week)" | Yes |
| **Top contributors** | Top 3-5 most active members | "@maria (82 msgs), @pedro (64 msgs)" | Yes (unless disabled) |
| **Hottest topic** | Most discussed keyword/phrase | "🔥 Hottest topic: Deployment strategies" | Yes |
| **Sentiment** | Overall group mood | "😊 Sentiment: Very positive" | Yes |
| **Media summary** | Photos/videos shared | "📸 45 images, 🎥 8 videos shared" | Optional |
| **Poll results** | Recent poll highlights | "📊 Latest poll: 87% voted for Feature A" | If poll exists |
| **Comparison** | Week-over-week or month-over-month | "↗️ +23% engagement vs last period" | Yes |

### Branding Control

**Free / Standard Tier (DEFAULT):**
```
📊 Weekly Summary
1,247 messages (+15% vs last week)
Top contributors: @maria (82 msgs), @pedro (64 msgs), @ana (51 msgs)
🔥 Hottest topic: Deployment strategies
😊 Sentiment: Very positive

Powered by SIGMA 🚀
👉 Get analytics for your community: https://sigma.ai?ref=summary
```

**With White-label Addon ($15/mo):**
```
📊 Weekly Summary
1,247 messages (+15% vs last week)
Top contributors: @maria (82 msgs), @pedro (64 msgs), @ana (51 msgs)
🔥 Hottest topic: Deployment strategies
😊 Sentiment: Very positive
```
*(No SIGMA branding, no link)*

---

## Platform-Specific Formatting

### Telegram (Rich Formatting)

Telegram supports:
- ✅ **Markdown** formatting (bold, italic, code)
- ✅ **Inline buttons** (optional: "View full report" button → portal)
- ✅ **Emojis** (heavy use for visual appeal)
- ✅ **Long messages** (4096 char limit)

**Example:**
```markdown
📊 **Weekly Summary** (Sep 23-29)

**Engagement:**
• 1,247 messages (+15% 📈)
• 156 active members (+8%)
• 342 reactions given

**Top Contributors:** 🏆
1. @maria — 82 messages
2. @pedro — 64 messages
3. @ana — 51 messages

**Hottest Topics:** 🔥
1. Deployment strategies (89 messages)
2. API design patterns (67 messages)

**Sentiment:** 😊 Very positive (+0.15 vs last week)

**Media:** 📸 45 images, 🎥 8 videos

---
_Powered by SIGMA 🚀_
[Get analytics for your community →](https://sigma.ai?ref=tg_summary)
```

### WhatsApp (Simple Formatting)

WhatsApp supports:
- ⚠️ **Limited formatting** (bold with *text*, italic with _text_)
- ❌ **No inline buttons** (use plain text link)
- ✅ **Emojis** (yes)
- ⚠️ **Message length** (prefer shorter, ~1000 chars)

**Example:**
```
📊 *Weekly Summary* (Sep 23-29)

*Engagement:*
1,247 messages (+15% 📈)
156 active members (+8%)

*Top Contributors:* 🏆
1. Maria — 82 messages
2. Pedro — 64 messages
3. Ana — 51 messages

*Hottest Topic:* 🔥
Deployment strategies (89 msgs)

*Sentiment:* 😊 Very positive

---
_Powered by SIGMA 🚀_
Get analytics: https://sigma.ai?ref=wa
```

---

## Configuration (Owner Settings)

Owners configure summaries via **PG:TW:88 (Summary Settings page)**.

### Available Options

| Setting | Options | Default | Notes |
|---------|---------|---------|-------|
| **Enable summaries** | On/Off | Off | Must opt-in |
| **Schedule** | Daily/Weekly/Monthly | Weekly | Can select multiple |
| **Post time** | HH:MM (tenant TZ) | 09:00 | 24-hour format |
| **Platforms** | WhatsApp, Telegram, Slack, Discord | All connected | Can exclude specific groups |
| **Include top contributors** | Yes/No | Yes | Privacy: some owners may want anonymous |
| **Include media summary** | Yes/No | No (addon) | Requires Media Intelligence addon |
| **Show SIGMA branding** | Always/Never | Always (unless White-label addon) | Upsell prompt if free tier |

### Upsell Prompts

If owner tries to **hide branding** without addon:
```
🔒 White-label Summaries
Remove "Powered by SIGMA" branding for a professional look.
Upgrade to White-label addon: $15/mo
[Upgrade Now] [Learn More]
```

If owner wants **media summaries** without addon:
```
📸 Media Intelligence Required
Get AI-powered photo/video analysis in your summaries.
Add Media Intelligence: $10/mo
[Add Now] [Learn More]
```

---

## Viral Growth Mechanics

### Free Tier Strategy

**Goal:** Every summary post is a micro-advertisement.

**How it works:**
1. Owner subscribes (free or paid)
2. Connects WhatsApp/Telegram group
3. Enables daily/weekly summaries
4. SIGMA posts summary WITH branding to group
5. **100-1000 members see the summary** (reach!)
6. Curious members click "Powered by SIGMA" link
7. Landing page: "Want analytics for YOUR community?"
8. Conversion funnel → new customers

**Metrics to track:**
- `MET:viral:summary-views` — Members who saw summaries
- `MET:viral:click-through` — Clicks on SIGMA link
- `MET:viral:conversion` — Clicks → signups
- `MET:viral:virality-coefficient` — New signups / existing customers (target: >1.0)

### White-label Addon Strategy

**Goal:** Monetize serious creators who want their own brand.

**Who buys this?**
- Professional course creators (don't want competitor branding)
- Agencies managing multiple communities (white-label for clients)
- Premium communities (pay for polish)
- Corporate internal teams (no external branding allowed)

**Positioning:**
> "Keep your brand clean. Remove SIGMA attribution and focus on YOUR community. $15/mo."

**Metrics to track:**
- `MET:monetization:white-label-attach` — % of paid customers with addon
- `MET:monetization:white-label-ltv` — Lifetime value increase (hypothesis: +40% retention)

---

## Technical Implementation

### Workflow

```mermaid
graph TB
    CRON[Azure Function: Scheduled Trigger] -->|Every hour| CHECK
    CHECK{Check schedule} -->|Due now| FETCH
    CHECK -->|Not due| END[Exit]

    FETCH[Fetch tenant configs] --> LOOP{For each tenant}
    LOOP --> METRICS[Get engagement metrics]
    METRICS --> GENERATE[Generate summary text]
    GENERATE --> BRANDING{Has white-label?}

    BRANDING -->|Yes| CLEAN[Remove SIGMA branding]
    BRANDING -->|No| BRANDED[Add 'Powered by SIGMA' + link]

    CLEAN --> POST
    BRANDED --> POST[Post to platforms]

    POST --> TG[Telegram Bot API]
    POST --> WA[WhatsApp Business API]
    POST --> TRACK[Track view/click events]

    LOOP -->|More tenants| LOOP
    LOOP -->|Done| END
```

### Data Sources

| Source | Type | Fields | Notes |
|--------|------|--------|-------|
| `SQLV:vw_engagement_summary` | View | messages_count, active_members, sentiment_avg, top_contributors[] | Pre-aggregated for performance |
| `SQLV:vw_period_comparison` | View | current_period, previous_period, pct_change | Week-over-week or month-over-month |
| `AGG:Tenant` | Aggregate | has_white_label_addon, summary_schedule, summary_enabled | Config flags |

### API Calls

**Telegram:**
```http
POST https://api.telegram.org/bot{TOKEN}/sendMessage
Content-Type: application/json

{
  "chat_id": -100123456789,
  "text": "📊 **Weekly Summary**...",
  "parse_mode": "Markdown",
  "disable_web_page_preview": true
}
```

**WhatsApp:**
```http
POST https://graph.facebook.com/v18.0/{PHONE_ID}/messages
Authorization: Bearer {ACCESS_TOKEN}
Content-Type: application/json

{
  "messaging_product": "whatsapp",
  "to": "5511987654321",
  "type": "text",
  "text": {
    "body": "📊 *Weekly Summary*..."
  }
}
```

### Error Handling

| Error | Scenario | Action |
|-------|----------|--------|
| `ERR:CONN:0401` | Telegram bot blocked | Log, notify owner via portal, retry in 24h |
| `ERR:CONN:0402` | WhatsApp rate limit | Queue message, retry with exponential backoff |
| `ERR:DATA:0501` | No data for period | Skip summary, log warning |
| `ERR:PERM:0301` | Bot not admin in group | Notify owner, pause summaries |

---

## Success Metrics

### Owner Value (Engagement)

| Metric | Target | Current | Notes |
|--------|--------|---------|-------|
| Owners enable summaries | 60% | TBD | Phase 1 goal |
| Average summary views/post | 150 | TBD | Depends on group size |
| Member feedback positive | >80% | TBD | Survey "Do you like summaries?" |

### SIGMA Value (Viral Growth)

| Metric | Target | Current | Notes |
|--------|--------|---------|-------|
| Click-through rate | 2% | TBD | 2% of viewers click link |
| Conversion rate | 5% | TBD | 5% of clicks → signup |
| Virality coefficient | 1.2 | TBD | Each customer brings 1.2 new customers |
| White-label attach rate | 15% | TBD | 15% of paid customers buy addon |

---

## Cross-References

- [Summary Settings Page](PG_TW_88_Summary_Settings) — Owner configuration UI
- [Pricing Model](17_Pricing_Model) — White-label addon pricing
- [Competitor Playbook](13_Competitor_Playbook) — MyGroupMetrics comparison
- [KPI Metric Mapping](55_KPI_Metric_Mapping) — Viral & monetization metrics
- [Connectors Deep Dive](62a_Connectors_WhatsApp_Telegram) — Platform-specific examples

---

← **Back:** [Playbook: RAG Module](89e_Playbook_RAG_Module)
↑ **Up:** [Home](Home)
→ **Next:** [Testing Strategy](90_Testing_Strategy)