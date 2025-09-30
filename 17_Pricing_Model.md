# Pricing Model

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** AS-IS

## Overview

**Strategy:** Freemium base + tiered subscriptions + add-on modules

**Key principles:**
1. **Viral free tier** - SIGMA branding drives discovery
2. **Value-based tiers** - Price scales with group size/features
3. **Add-on monetization** - Power users pay for advanced features
4. **Geographic pricing** - Localized for Brazil (R$) and Australia (AUD)

---

## Subscription Tiers

| Plan | Price/mo (USD) | Groups | Messages/mo | Features | Target Customer |
|------|----------------|--------|-------------|----------|-----------------|
| **Free** | $0 | 1 | 5,000 | Basic analytics, SIGMA branding required | Individuals, trial users |
| **Nano** | $9 | 2 | 20,000 | + Polls | Small communities |
| **Starter** | $19 | 5 | 50,000 | + Guardian basic, Rankings | Content creators, educators |
| **Plus** | $39 | 10 | 100,000 | + Broadcasts, Multi-platform | Growing communities, teams |
| **Pro** | $79 | 25 | 250,000 | + Advanced analytics, Priority support | Agencies, larger groups |
| **Enterprise** | Custom | Unlimited | Custom | + SSO, SLA, DPA, Dedicated support | Corporations, universities |

### Tier Details

#### Free Tier

**Included:**
- ✅ 1 connected group
- ✅ 5,000 messages/month
- ✅ Basic dashboard (7-day view)
- ✅ Basic sentiment analysis
- ✅ **Automated summaries WITH SIGMA branding**
- ✅ Telegram + WhatsApp connectors

**Limitations:**
- ❌ Cannot hide SIGMA branding (must show "Powered by SIGMA")
- ❌ No week-over-week comparisons
- ❌ No polls
- ❌ No broadcasts
- ❌ No exports

**Viral strategy:** Every summary post = free advertising

#### Starter ($19/mo) ⭐ RECOMMENDED FOR MVP

**Everything in Free, plus:**
- ✅ 5 connected groups
- ✅ 50,000 messages/month
- ✅ Week-over-week comparisons
- ✅ Top contributors rankings
- ✅ **Polls** (up to 20/month)
- ✅ **Guardian basic** (rule-based moderation)
- ✅ 30-day analytics history
- ✅ CSV exports

**Target:** Bootcamp instructors, course creators, small community managers

#### Plus ($39/mo)

**Everything in Starter, plus:**
- ✅ 10 connected groups
- ✅ 100,000 messages/month
- ✅ **Broadcasts** (multi-platform messaging)
- ✅ Unlimited polls
- ✅ 90-day analytics history
- ✅ Custom time periods
- ✅ JSON exports

**Target:** Growing communities, remote teams, agencies (small)

#### Pro ($79/mo)

**Everything in Plus, plus:**
- ✅ 25 connected groups
- ✅ 250,000 messages/month
- ✅ Advanced analytics (cohort analysis)
- ✅ 180-day analytics history
- ✅ Priority support (4-hour response SLA)
- ✅ Multiple workspaces
- ✅ Custom branding (white-label included)

**Target:** Agencies, large communities, corporate teams

#### Enterprise (Custom)

**Everything in Pro, plus:**
- ✅ Unlimited groups
- ✅ Unlimited messages
- ✅ **SSO (SAML/OIDC)**
- ✅ **Data Processing Agreement (DPA)**
- ✅ **99.9% uptime SLA**
- ✅ Dedicated account manager
- ✅ Custom integrations
- ✅ Multi-region data residency (AU/BR/US/EU)
- ✅ Audit logs export
- ✅ Custom retention policies

**Minimum:** $500/mo

**Target:** Universities, large corporations, government

---

## Add-ons (Optional Upgrades)

### Phase 1 Add-ons (MVP)

| Add-on | Price/mo | What You Get | Available On | Phase |
|--------|----------|--------------|--------------|-------|
| **White-label Summaries** | $15 | Remove "Powered by SIGMA" from automated summary posts. Keep your brand clean. | Starter+ | 1 |
| **Sentiment Pro** | $5 | Advanced mood tracking with alerts when sentiment drops. Topic-based sentiment analysis. | Starter+ | 1 |
| **Media Intelligence** | $10 | Deep photo/video analysis: OCR, NSFW detection, scene recognition, brand logo tracking. | Starter+ | 1 |
| **Broadcasts Pro** | $10 | Scheduled messages, A/B testing, delivery analytics, advanced targeting. | Plus+ | 1 |

### Phase 2 Add-ons

| Add-on | Price/mo | What You Get | Available On | Phase |
|--------|----------|--------------|--------------|-------|
| **Guardian Pro (ML)** | $10 | ML-powered moderation: learns from your decisions, detects subtle violations, image moderation. | Plus+ | 2 |
| **Ask-DB (Living RAG)** | $10 | AI answers using your knowledge base. Auto-syncs blogs, videos, promoted chats. Never outdated. | Plus+ | 2 |
| **Embeddable SDK** | $20 | JavaScript SDK to embed SIGMA stats into your website/portal/LMS. 10k API requests/hour. | Plus+ | 2 |

### Phase 3 Add-ons

| Add-on | Price | What You Get | Available On | Phase |
|--------|-------|--------------|--------------|-------|
| **YouTube Live Moderation** | $10/hour | Real-time high-volume chat moderation during live streams (event-based pricing). | Pro+ | 3 |
| **Custom ML Models** | Custom | Train custom moderation/classification models on your data. | Enterprise | 3 |

### Bundle Deals

| Bundle | Regular Price | Bundle Price | Savings | Includes |
|--------|---------------|--------------|---------|----------|
| **Creator Bundle** | $30/mo | $25/mo | $5 | White-label + Sentiment Pro + Media Intelligence |
| **Power User Bundle** | $45/mo | $40/mo | $5 | Guardian Pro + Ask-DB + Sentiment Pro |
| **Agency Bundle** | $60/mo | $50/mo | $10 | White-label + Embeddable SDK + Broadcasts Pro |
| **Everything Bundle** | $80/mo | $65/mo | $15 | All Phase 1 + Phase 2 addons |

---

## Pricing Decision Tree

```mermaid
graph TB
    START[Choose SIGMA plan] --> Q1{Group size?}

    Q1 -->|1 group, testing| FREE[Free Tier]
    Q1 -->|2-5 groups| Q2{Need polls?}
    Q1 -->|6-10 groups| PLUS[Plus $39]
    Q1 -->|10+ groups| PRO[Pro $79]

    Q2 -->|No| NANO[Nano $9]
    Q2 -->|Yes| STARTER[Starter $19]

    STARTER --> Q3{Need white-label?}
    Q3 -->|Yes| WL[+ White-label $15]
    Q3 -->|No| Q4

    WL --> Q4{Professional creator?}
    Q4 -->|Yes| CREATOR[+ Creator Bundle $25]
    Q4 -->|No| END

    PLUS --> Q5{Need SDK embedding?}
    Q5 -->|Yes| SDK[+ SDK $20 or Agency Bundle $50]
    Q5 -->|No| END

    PRO --> Q6{White-label included}
    Q6 --> END[Start using SIGMA!]

    FREE --> VIRAL[Summaries show SIGMA branding → Viral growth!]
```

---

## Geographic Pricing

### Brazil (pt-BR)

| Plan | Price (BRL) | USD Equivalent | Notes |
|------|-------------|----------------|-------|
| Free | R$ 0 | $0 | SIGMA branding required |
| Nano | R$ 47 | ~$9 | |
| Starter | R$ 99 | ~$19 | Most popular in Brazil |
| Plus | R$ 199 | ~$39 | |
| Pro | R$ 399 | ~$79 | |

**Payment methods:**
- PIX (instant bank transfer) - preferred
- Boleto (invoice payment)
- International credit cards

**Localization:**
- All UI in Portuguese (pt-BR)
- Support in Portuguese
- Local data residency option (São Paulo region)

### Australia

| Plan | Price (AUD) | USD Equivalent |
|------|-------------|----------------|
| Free | $0 | $0 |
| Nano | $14 | ~$9 |
| Starter | $29 | ~$19 |
| Plus | $59 | ~$39 |
| Pro | $119 | ~$79 |

**Payment methods:**
- Credit cards (Visa, Mastercard, Amex)
- Bank transfer

---

## Usage-Based Overage

### Message Overage

| Tier | Included Messages | Overage Rate | Soft Cap | Hard Cap |
|------|-------------------|--------------|----------|----------|
| Free | 5,000 | - | 5,000 | 5,000 (blocks) |
| Nano | 20,000 | $5 per 10k | 30,000 | - |
| Starter | 50,000 | $10 per 25k | 75,000 | - |
| Plus | 100,000 | $20 per 50k | 150,000 | - |
| Pro | 250,000 | $30 per 100k | 400,000 | - |

**Example:** Starter plan customer sends 60,000 messages in a month
- Included: 50,000
- Overage: 10,000 messages
- Charge: $10 (one 25k block)
- Total bill: $19 (base) + $10 (overage) = $29

### Add-on Usage

**Guardian Pro (ML):**
- Included: 1,000 flags/month
- Overage: $5 per 1,000 flags

**Ask-DB (RAG):**
- Included: 500 queries/month
- Overage: $10 per 1,000 queries

**Embeddable SDK:**
- Included: 10,000 API requests/hour
- Overage: $20 per additional 10k/hr

---

## Retention Multipliers (Pre-Payment Discounts)

| Payment Period | Multiplier | Effective Discount | Example (Starter $19) |
|----------------|------------|--------------------|------------------------|
| Monthly | 1.0x | 0% | $19/mo |
| Quarterly (3mo) | 0.95x | 5% off | $54 ($18/mo) |
| Semi-Annual (6mo) | 0.90x | 10% off | $102 ($17/mo) |
| Annual (12mo) | 0.80x | 20% off | $182 ($15.17/mo) |

**Strategy:** Encourage annual pre-payment for cash flow + reduced churn

---

## Gating Flags (Feature Access Control)

| Feature | Free | Nano | Starter | Plus | Pro | Enterprise |
|---------|------|------|---------|------|-----|------------|
| `analytics.basic` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `analytics.comparison` | ❌ | ❌ | ✅ | ✅ | ✅ | ✅ |
| `analytics.advanced` | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |
| `polls.enabled` | ❌ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `polls.unlimited` | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| `guardian.basic` | ❌ | ❌ | ✅ | ✅ | ✅ | ✅ |
| `guardian.ml` | ❌ | ❌ | Addon | Addon | Addon | ✅ |
| `broadcasts.enabled` | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| `broadcasts.advanced` | ❌ | ❌ | ❌ | Addon | Addon | ✅ |
| `summaries.enabled` | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| `summaries.whitelabel` | ❌ | Addon | Addon | Addon | ✅ | ✅ |
| `askdb.enabled` | ❌ | ❌ | Addon | Addon | Addon | ✅ |
| `sdk.enabled` | ❌ | ❌ | ❌ | Addon | Addon | ✅ |
| `sso.enabled` | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |
| `export.csv` | ❌ | ❌ | ✅ | ✅ | ✅ | ✅ |
| `export.json` | ❌ | ❌ | ❌ | ✅ | ✅ | ✅ |
| `export.api` | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ |

---

## Expansion & Upsell Strategy

### In-App Upsell Triggers

| Trigger | Shown To | Message | CTA |
|---------|----------|---------|-----|
| **Usage approaching limit** | Free tier (4,500/5,000 messages) | "You're almost at your 5k message limit. Upgrade to Starter for 50k messages + polls!" | [Upgrade to Starter →] |
| **Poll creation blocked** | Free/Nano user clicks "Create Poll" | "🔒 Polls available on Starter plan ($19/mo). Create unlimited polls!" | [Upgrade Now →] |
| **Branding toggle disabled** | User tries to hide SIGMA branding | "🏷️ White-label Summaries ($15/mo) removes all SIGMA branding." | [Add White-label →] |
| **Export limit reached** | Starter user exports 5th CSV this month | "Need more exports? Plus plan includes unlimited CSV + JSON exports." | [Upgrade to Plus →] |
| **SDK access attempt** | User clicks SDK docs | "📊 Embeddable SDK addon ($20/mo) lets you embed stats in your website." | [Add SDK →] |

### Expansion Playbook

**Month 1-2:** Customer uses Free tier
- Goal: Get comfortable with analytics
- Trigger: Usage approaching limit → Upgrade to Starter

**Month 3-6:** Customer on Starter
- Goal: Discover polls, rankings, guardian
- Trigger: Create 20+ polls → Upgrade to Plus (unlimited polls)

**Month 7-12:** Customer on Plus
- Goal: Advanced workflows (broadcasts, Ask-DB)
- Trigger: Send 10+ broadcasts → Add Broadcasts Pro addon

**Month 12+:** Customer on Pro or Enterprise
- Goal: White-label, SDK, enterprise features
- Trigger: Manage 25+ groups → Upgrade to Enterprise

---

## Competitive Pricing Analysis

| Competitor | Price Range | Our Position | Strategy |
|------------|-------------|--------------|----------|
| **MyGroupMetrics** | R$890-2,999/mo ($180-600) | **Undercut** | Starter $19 = R$99 (5x cheaper) |
| **Combot** (Telegram) | $0-20/mo | **Competitive** | Free-Starter tiers match, Plus adds value |
| **Circle/Mighty Networks** | $39-100+/mo | **Undercut** | Plus $39 vs their $100+ (no migration needed) |
| **Generic analytics tools** | $50-500/mo | **Undercut** | Starter-Pro range cheaper + chat-specific |

**Positioning:**
- **vs MyGroupMetrics:** "5x cheaper + multi-platform (Telegram + WhatsApp)"
- **vs Combot:** "Advanced analytics + multi-platform (not just Telegram)"
- **vs Circle:** "No migration needed + $39 vs $100+"
- **vs Generic tools:** "Built for chat communities, not websites"

---

## Revenue Projections

### Target Customer Mix (Year 1)

| Tier | Customers | MRR/Customer | Total MRR | % of Total |
|------|-----------|--------------|-----------|------------|
| Free | 500 | $0 | $0 | 0% (viral engine) |
| Nano | 30 | $9 | $270 | 3% |
| Starter | 100 | $19 | $1,900 | 22% |
| Plus | 50 | $39 | $1,950 | 23% |
| Pro | 15 | $79 | $1,185 | 14% |
| Enterprise | 3 | $500 | $1,500 | 18% |
| **Add-ons** | 80 | $20 avg | $1,600 | 19% |
| **Total** | 698 | - | **$8,405** | 100% |

### Add-on Attach Rates (Target)

| Add-on | Attach Rate | Avg Customers | MRR Contribution |
|--------|-------------|---------------|------------------|
| White-label | 25% of Starter+ | 40 | $600 |
| Sentiment Pro | 15% of Starter+ | 25 | $125 |
| Media Intelligence | 20% of Starter+ | 33 | $330 |
| Broadcasts Pro | 30% of Plus+ | 20 | $200 |
| Guardian Pro | 15% of Plus+ (Phase 2) | 10 | $100 |
| Ask-DB | 20% of Plus+ (Phase 2) | 13 | $130 |
| SDK | 10% of Plus+ (Phase 2) | 7 | $140 |
| **Total** | - | - | **$1,625/mo** |

---

## Financial Breakeven Analysis

### Phase 1 Costs (MVP)

| Cost Category | Monthly | Annual |
|---------------|---------|--------|
| **Infrastructure** | $220 | $2,640 |
| Azure (DB, Functions, Storage) | $180 | $2,160 |
| OpenAI API | $30 | $360 |
| Monitoring/Logging | $10 | $120 |
| **Software/Tools** | $150 | $1,800 |
| Stripe fees (assume $1k MRR) | $30 | $360 |
| Email (SendGrid) | $20 | $240 |
| CI/CD (GitHub Actions) | $50 | $600 |
| Misc SaaS | $50 | $600 |
| **Total** | **$370/mo** | **$4,440/yr** |

**Breakeven:** 20 Starter customers ($19 x 20 = $380) OR 10 Plus customers ($39 x 10 = $390)

### Phase 2 Costs (With Growth)

| Cost Category | Monthly (100 customers) |
|---------------|------------------------|
| Infrastructure | $1,100 |
| Software/Tools | $400 |
| Support (0.5 FTE) | $2,500 |
| **Total** | **$4,000/mo** |

**Breakeven:** 50 customers @ $80 avg OR Target MRR: $4,000+

---

## Cross-References

- **Summaries:** [Summary Posts Playbook](89f_Playbook_Summary_Posts) — White-label addon details
- **SDK:** [Embeddable Widgets](47b_SDK_Embeddable_Widgets) — SDK addon technical details
- **Strategy:** [Strategy & Phasing](16_Strategy_Phasing) — Phase 1 vs 2 features
- **Business:** [Business Overview](10_Business_Overview) — Target market, positioning
- **Competitor:** [Competitor Playbook](13_Competitor_Playbook) — Pricing comparison

---

← **Back:** [Strategy & Phasing](16_Strategy_Phasing)
↑ **Up:** [Home](Home)
→ **Next:** [Feature Acceptance Matrix](18_Feature_Acceptance_Matrix)