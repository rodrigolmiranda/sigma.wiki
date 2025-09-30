# Tenant Workspace Page: Summary Settings

> **Status:** Draft
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** AS-IS

| Field | Value |
|-------|-------|
| Spec Version | 1.0.0 |
| Status | Draft |
| Last Updated | 2025-09-30 |
| Owner | Product |
| Page ID | PG:TW:08.8 |

## Purpose

Configure automated summary posts that SIGMA sends to chat groups daily/weekly/monthly. Control what metrics to share, when to post, and whether to show SIGMA branding.

**Key value:** Owners keep members engaged + SIGMA gets viral growth (free tier) or monetization (white-label addon).

---

## User Flow

```mermaid
graph TB
    START[Owner opens Summary Settings] --> CHECK{Summaries enabled?}

    CHECK -->|No| ENABLE[Toggle ON]
    CHECK -->|Yes| CONFIGURE

    ENABLE --> CONFIGURE[Configure schedule & content]
    CONFIGURE --> PLATFORMS[Select platforms/groups]
    PLATFORMS --> BRANDING{Want to hide branding?}

    BRANDING -->|No branding addon| FREE[Show 'Powered by SIGMA']
    BRANDING -->|Has white-label addon| PREMIUM[Hide SIGMA branding]
    BRANDING -->|Wants addon| UPSELL[Show upgrade prompt]

    FREE --> PREVIEW[Preview summary]
    PREMIUM --> PREVIEW
    UPSELL -->|User upgrades| PREMIUM
    UPSELL -->|User cancels| FREE

    PREVIEW --> SAVE[Save settings]
    SAVE --> CONFIRM[Show confirmation + next post time]
```

---

## Data Sources

| Source ID | Type | Fields (key) | Class | PII | Notes |
|-----------|------|--------------|-------|-----|-------|
| GQL:GetTenantSummaryConfig | GraphQL | enabled, schedule, contentOptions, platforms | Confidential | N | Tenant config |
| GQL:GetConnectedPlatforms | GraphQL | [{platform, groupId, groupName}] | Confidential | N | Available groups |
| GQL:GetTenantAddons | GraphQL | [{addonId, name, active}] | Confidential | N | Check white-label addon |

---

## UI Elements

| UI ID | Type | Binds To | Shape (excerpt) | Privacy/PII | Notes |
|-------|------|----------|-----------------|-------------|-------|
| UI:TW:08.8:01 | Toggle | summaryEnabled | boolean | N/A | Master on/off |
| UI:TW:08.8:02 | Dropdown (multi) | scheduleOptions | ['daily', 'weekly', 'monthly'] | N/A | Can select multiple |
| UI:TW:08.8:03 | Time Picker | postTime | "HH:MM" | N/A | 24-hour format |
| UI:TW:08.8:04 | Timezone Display | tenantTimezone | "America/Sao_Paulo" | N/A | Auto-detected, read-only |
| UI:TW:08.8:05 | Checkbox Group | contentOptions | {topContributors, mediaStats, polls, sentiment} | N/A | Select what to include |
| UI:TW:08.8:06 | Platform Selector | platforms | [{id, name, checked}] | N/A | Multi-select connected groups |
| UI:TW:08.8:07 | Branding Toggle | hideBranding | boolean (disabled if no addon) | N/A | Shows upsell if disabled |
| UI:TW:08.8:08 | Upsell Card | addonPromo | {title, price, cta} | N/A | Inline upgrade prompt |
| UI:TW:08.8:09 | Preview Panel | summaryPreview | Formatted text | N/A | Live preview of summary |
| UI:TW:08.8:10 | Next Post Info | nextPostTime | "Next post: Mon, Oct 2, 9:00 AM" | N/A | Calculated based on schedule |

---

## Actions & Events

| Action ID | Label | Trigger | Event Emitted | Workflow | Error Codes | Test IDs |
|-----------|-------|---------|---------------|----------|-------------|----------|
| ACT:TW:08.8:01 | Enable Summaries | Toggle switch | EVT:summary.config.enabled | WF:summary-config-update | ERR:CONF:0501 | TEST:e2e:TW:08.8:enable |
| ACT:TW:08.8:02 | Update Schedule | Dropdown change | EVT:summary.schedule.updated | WF:summary-config-update | ERR:CONF:0502 | TEST:e2e:TW:08.8:schedule |
| ACT:TW:08.8:03 | Toggle Content Option | Checkbox | EVT:summary.content.toggled | WF:summary-config-update | - | TEST:unit:TW:08.8:content |
| ACT:TW:08.8:04 | Select Platforms | Multi-select | EVT:summary.platforms.updated | WF:summary-config-update | ERR:CONF:0503 | TEST:e2e:TW:08.8:platforms |
| ACT:TW:08.8:05 | Upgrade to White-label | Button click | EVT:addon.upgrade.initiated | WF:addon-purchase | ERR:PAY:0001 | TEST:e2e:TW:08.8:upgrade |
| ACT:TW:08.8:06 | Save Settings | Button click | EVT:summary.config.saved | WF:summary-config-save | ERR:CONF:0504 | TEST:e2e:TW:08.8:save |
| ACT:TW:08.8:07 | Send Test Summary | Button click | EVT:summary.test.sent | WF:summary-test-send | ERR:CONN:0401 | TEST:e2e:TW:08.8:test |

---

## Page Layout (Wireframe)

```
┌─────────────────────────────────────────────────────────────────┐
│ Summary Settings                                      [Help ℹ️]  │
├─────────────────────────────────────────────────────────────────┤
│                                                                   │
│ ┌─────────────────────────────────────────────────────────────┐ │
│ │ 📊 Automated Summaries                                       │ │
│ │                                                               │ │
│ │ Post engagement stats directly to your chat groups.          │ │
│ │ Members stay informed. You stay engaged.                     │ │
│ │                                                               │ │
│ │ Enable summaries: [ON  / OFF]  ← UI:TW:08.8:01              │ │
│ └─────────────────────────────────────────────────────────────┘ │
│                                                                   │
│ ─────────────── Schedule ─────────────────                       │
│                                                                   │
│ Frequency: [✓ Daily] [✓ Weekly] [ Monthly]  ← UI:TW:08.8:02    │
│ Post time: [09]:[00] [America/Sao_Paulo] ← UI:TW:08.8:03/04    │
│                                                                   │
│ Next post: Monday, Oct 2, 9:00 AM                               │
│                                                                   │
│ ─────────────── Content ───────────────────                     │
│                                                                   │
│ Include in summaries:                     ← UI:TW:08.8:05       │
│ [✓] Top contributors (leaderboard)                              │
│ [✓] Engagement comparison (week-over-week)                      │
│ [✓] Sentiment analysis                                          │
│ [✓] Hottest topics                                              │
│ [ ] Media summary (photos/videos) 🔒 Requires addon            │
│ [✓] Recent poll results (if available)                          │
│                                                                   │
│ ─────────────── Platforms ──────────────────                    │
│                                                                   │
│ Post to:                                  ← UI:TW:08.8:06       │
│ [✓] Telegram: JavaScript Bootcamp (2,453 members)              │
│ [✓] WhatsApp: VIP Students Group (127 members)                 │
│ [ ] Slack: Company Team Chat (disabled - not connected)         │
│                                                                   │
│ ─────────────── Branding ────────────────────                   │
│                                                                   │
│ ┌───────────────────────────────────────────────────────────┐   │
│ │ 🏷️ White-label Summaries                 ← UI:TW:08.8:08  │   │
│ │                                                             │   │
│ │ Remove "Powered by SIGMA" branding for a clean,            │   │
│ │ professional look.                                          │   │
│ │                                                             │   │
│ │ $15/mo · Includes:                                          │   │
│ │ ✓ No SIGMA branding in summaries                           │   │
│ │ ✓ No external links                                        │   │
│ │ ✓ Keep 100% of member attention on YOUR brand              │   │
│ │                                                             │   │
│ │ [Upgrade to White-label →]                                 │   │
│ └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│ Show branding: [ON / OFF] 🔒                 ← UI:TW:08.8:07    │
│                 ↑ Upgrade to unlock                              │
│                                                                   │
│ ─────────────── Preview ──────────────────                      │
│                                                                   │
│ ┌───────────────────────────────────────────────────────────┐   │
│ │ 📊 Weekly Summary (Sep 23-29)         ← UI:TW:08.8:09     │   │
│ │                                                             │   │
│ │ Engagement:                                                 │   │
│ │ • 1,247 messages (+15% 📈)                                  │   │
│ │ • 156 active members (+8%)                                  │   │
│ │                                                             │   │
│ │ Top Contributors: 🏆                                        │   │
│ │ 1. @maria — 82 messages                                    │   │
│ │ 2. @pedro — 64 messages                                    │   │
│ │ 3. @ana — 51 messages                                      │   │
│ │                                                             │   │
│ │ Hottest Topic: 🔥                                           │   │
│ │ Deployment strategies (89 messages)                         │   │
│ │                                                             │   │
│ │ Sentiment: 😊 Very positive                                │   │
│ │                                                             │   │
│ │ ───────────────────────────────                            │   │
│ │ Powered by SIGMA 🚀                                         │   │
│ │ 👉 Get analytics: https://sigma.ai                         │   │
│ └───────────────────────────────────────────────────────────┘   │
│                                                                   │
│ [Send Test Summary]  [Cancel]  [Save Settings]                  │
│                                                                   │
└─────────────────────────────────────────────────────────────────┘
```

---

## Content Options Details

### Available Content Blocks

| Option | Description | Example Output | Requires Addon? |
|--------|-------------|----------------|-----------------|
| **Top contributors** | Leaderboard of most active members | "Top contributors: @maria (82 msgs), @pedro (64 msgs)" | No |
| **Engagement comparison** | Week-over-week or month-over-month % change | "1,247 messages (+15% vs last week)" | No |
| **Sentiment analysis** | Overall group mood with emoji | "😊 Sentiment: Very positive" | No (basic), Yes (Pro) |
| **Hottest topics** | Most discussed keywords | "🔥 Hottest topic: Deployment strategies" | No |
| **Media summary** | Count of photos/videos shared | "📸 45 images, 🎥 8 videos" | Yes (Media Intelligence $10/mo) |
| **Poll results** | Recent poll participation/results | "📊 Latest poll: 87% voted for Feature A" | No |

### Privacy Controls

**Top contributors list:**
- Owner can disable if they want anonymous community
- Default: Show top 3-5 members
- Option: Show count only (e.g., "Top contributor: 82 messages" without username)

---

## Validation Rules

| Field | Rule | Error Message | Error Code |
|-------|------|---------------|------------|
| Schedule | Must select at least one (daily/weekly/monthly) | "Please select at least one frequency" | ERR:CONF:0502 |
| Post time | Must be valid HH:MM format | "Invalid time format. Use HH:MM (e.g., 09:00)" | ERR:CONF:0502 |
| Platforms | Must select at least one connected platform | "Please select at least one group to post summaries" | ERR:CONF:0503 |
| Content options | Must select at least 3 content blocks | "Summaries need at least 3 content types to be useful" | ERR:CONF:0501 |

---

## Workflow: Save Summary Settings {#wf-save-settings}

```mermaid
sequenceDiagram
    participant Owner
    participant UI
    participant API
    participant DB
    participant Scheduler

    Owner->>UI: Configure settings
    Owner->>UI: Click "Save Settings"

    UI->>UI: Validate inputs

    alt Validation fails
        UI-->>Owner: Show error messages
    else Validation passes
        UI->>API: mutation UpdateSummaryConfig
        API->>DB: Update tenant config
        DB-->>API: Config saved
        API->>Scheduler: Recalculate next post time
        Scheduler-->>API: Next post: "Mon, Oct 2, 9:00 AM"
        API-->>UI: Success + next post info
        UI-->>Owner: ✓ Settings saved. Next post: Mon, Oct 2, 9:00 AM
    end
```

---

## Workflow: Upgrade to White-label {#wf-upgrade-white-label}

```mermaid
sequenceDiagram
    participant Owner
    participant UI
    participant API
    participant Stripe
    participant DB

    Owner->>UI: Click "Upgrade to White-label"
    UI->>UI: Open upgrade modal
    Owner->>UI: Confirm upgrade ($15/mo)

    UI->>API: mutation PurchaseAddon(WHITE_LABEL_SUMMARIES)
    API->>Stripe: Create subscription item
    Stripe-->>API: Success (subscription updated)
    API->>DB: Update tenant addons
    DB-->>API: Addon activated

    API-->>UI: Success
    UI-->>Owner: ✓ White-label activated! Branding will be removed from next summary.
    UI->>UI: Enable "Hide branding" toggle
```

---

## RBAC Hooks

| Scope | Object ID | Permission | Notes |
|-------|-----------|------------|-------|
| Page | PG:TW:08.8 | read | Owner, Admin, Moderator |
| Page | PG:TW:08.8 | edit | Owner, Admin only |
| Action | ACT:TW:08.8:01 | execute | Owner, Admin (enable/disable summaries) |
| Action | ACT:TW:08.8:06 | execute | Owner, Admin (save settings) |
| Action | ACT:TW:08.8:05 | execute | Owner only (purchase addon) |

---

## Dictionary Keys (i18n)

| Key | en-US | pt-BR | Notes |
|-----|-------|-------|-------|
| TXT:PG:TW:08.8.title | Summary Settings | Configurações de Resumo | Page title |
| TXT:UI:TW:08.8:01.label | Enable summaries | Ativar resumos | Toggle label |
| TXT:UI:TW:08.8:02.label | Frequency | Frequência | Dropdown label |
| TXT:UI:TW:08.8:03.label | Post time | Horário de envio | Time picker label |
| TXT:UI:TW:08.8:05.label | Content options | Opções de conteúdo | Checkbox group label |
| TXT:UI:TW:08.8:08.title | White-label Summaries | Resumos Sem Marca | Upsell card title |
| TXT:UI:TW:08.8:08.cta | Upgrade to White-label | Fazer upgrade | Button text |
| TXT:ACT:TW:08.8:06.label | Save Settings | Salvar Configurações | Save button |
| TXT:ACT:TW:08.8:07.label | Send Test Summary | Enviar Teste | Test button |

---

## Test Hooks

| Test ID | Test Type | Scenario | Expected |
|---------|-----------|----------|----------|
| TEST:e2e:TW:08.8:enable | E2E | Enable summaries toggle | Config updated, scheduler activated |
| TEST:e2e:TW:08.8:schedule | E2E | Change schedule from weekly to daily | Next post time recalculated |
| TEST:e2e:TW:08.8:platforms | E2E | Select Telegram, unselect WhatsApp | Summary only posted to Telegram |
| TEST:e2e:TW:08.8:upgrade | E2E | Upgrade to white-label addon | Stripe charged, addon activated, toggle unlocked |
| TEST:e2e:TW:08.8:save | E2E | Save all settings | Config persisted, confirmation shown |
| TEST:e2e:TW:08.8:test | E2E | Send test summary | Summary posted to selected groups |
| TEST:unit:TW:08.8:content | Unit | Toggle content options | Preview updates in real-time |

---

## Cross-Links

- **Workflow:** [Summary Posts Playbook](89f_Playbook_Summary_Posts#wf-summary-generation) — How summaries are generated
- **Requirements:** [FR-066](30_Requirements_FR_and_NFR#fr-066) — Summary configuration requirement
- **Pricing:** [Pricing Model](17_Pricing_Model) — White-label addon details
- **Metrics:** [KPI Mapping](55_KPI_Metric_Mapping#met-viral) — Viral growth metrics
- **Related Pages:** [Top Contributors](PG_TW_40_Top_Contributors) — Where ranking data comes from

---

← **Back:** [Tenant Workspace Page: Data Exports](PG_TW_87_Data_Exports)
↑ **Up:** [Tenant Workspace Sitemap](97_Portal_TW_Sitemap)
→ **Next:** [Testing Strategy](90_Testing_Strategy)