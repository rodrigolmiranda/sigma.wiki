# MVP Plan - SIGMA Platform

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** Phase 1 MVP Definition

## Executive Summary

**Goal:** Launch SIGMA MVP focusing on Telegram + WhatsApp with top features for content creators and group administrators.

**Timeline:** Phase 1 (3-4 months)
**Target:** 10 paying customers, stable platform
**Success Criteria:** $380+ MRR, 70%+ retention, <4h flag triage time

---

## What's In MVP (Phase 1)

### Core Platforms
✅ **Telegram** - Full support (native polls, rich formatting, large groups)
✅ **WhatsApp** - Full support (limited by platform constraints)
❌ Slack - Phase 2
❌ Discord - Phase 2

### Core Features

#### 1. Analytics & Insights ✅
- **Dashboard** with week-over-week comparisons ([PG_TW_32_Dashboard](PG_TW_32_Dashboard))
  - Messages volume + % change
  - Active members + trend
  - Sentiment score
  - Engagement rate

- **Top Contributors Rankings** ([PG_TW_40_Top_Contributors](PG_TW_40_Top_Contributors))
  - Leaderboard with engagement scores
  - "Member of the Week"
  - Week-over-week rank changes
  - Inactive member detection

- **Engagement Analytics** ([PG_TW_39_Engagement_Analytics](PG_TW_39_Engagement_Analytics))
  - Timeseries charts
  - Platform breakdowns
  - Custom time periods

#### 2. Automated Summary Posts ✅ (VIRAL GROWTH DRIVER)
- **Daily/Weekly/Monthly summaries** posted TO chat groups ([89f_Playbook_Summary_Posts](89f_Playbook_Summary_Posts))
- Content includes:
  - Message volume + % change
  - Top 3-5 contributors
  - Hottest topics
  - Sentiment mood
  - Comparison vs previous period

- **Free tier:** Shows "Powered by SIGMA" (viral loop)
- **White-label addon ($15/mo):** Remove branding ([PG_TW_88_Summary_Settings](PG_TW_88_Summary_Settings))

#### 3. Polls ✅
- Create once, post to multiple platforms
- Native Telegram polls
- Simulated WhatsApp polls (numbered responses)
- Real-time results aggregation
- Participation tracking

#### 4. Broadcasts ✅
- Multi-platform messaging
- Send to all connected groups at once
- Schedule for later
- Delivery tracking

#### 5. Guardian (Content Moderation) ✅
- Rule-based moderation (keywords, regex)
- Flag queue for moderators
- Context-rich triage interface
- Auto-delete (Telegram) or alert (WhatsApp)
- Mean triage time tracking

#### 6. Basic Sentiment Analysis ✅
- Overall group mood (-1 to +1)
- Trend arrows (improving/declining)
- Emoji representation (😊😐😤)

---

## What's NOT in MVP (Phase 2+)

❌ **Ask-DB (Living RAG)** - Phase 2
❌ **Guardian ML** (machine learning moderation) - Phase 2
❌ **Embeddable SDK** - Phase 2
❌ **Advanced sentiment** (topic-based, alerts) - Phase 2
❌ **Media Intelligence** (OCR, NSFW detection) - Phase 2
❌ **Custom reports builder** - Phase 2
❌ **Slack/Discord connectors** - Phase 2
❌ **LNHub LMS integration** - Phase 3+

---

## Pricing (MVP Tiers)

| Tier | Price | Features | Target Customer |
|------|-------|----------|-----------------|
| **Free** | $0 | 1 group, 5k msgs, basic analytics, **summaries with SIGMA branding** | Trial users, viral engine |
| **Nano** | $9 | 2 groups, 20k msgs, + polls | Small communities |
| **Starter** ⭐ | $19 | 5 groups, 50k msgs, + rankings, guardian, exports | **Primary MVP target** |
| **Plus** | $39 | 10 groups, 100k msgs, + broadcasts, unlimited polls | Growing communities |
| **Pro** | $79 | 25 groups, 250k msgs, + advanced analytics, white-label included | Agencies |

### MVP Add-ons (Phase 1)

| Add-on | Price | Description |
|--------|-------|-------------|
| **White-label Summaries** | $15/mo | Remove "Powered by SIGMA" from summary posts |
| **Sentiment Pro** | $5/mo | Advanced mood tracking with alerts |
| **Media Intelligence** | $10/mo | Photo/video analysis (OCR, NSFW) |
| **Broadcasts Pro** | $10/mo | Scheduled messages, A/B testing |

**See full pricing:** [17_Pricing_Model](17_Pricing_Model)

---

## MVP User Personas (Primary)

### 1. Bootcamp Instructor / Course Creator
- **Group size:** 50-500 students
- **Platform:** Telegram (primary) or WhatsApp
- **Pain:** "I don't know who's engaged. I answer the same questions daily."
- **Value:** Rankings show top students, summaries keep everyone informed, polls gather feedback
- **Willingness to pay:** $19-39/mo

### 2. Community Manager / Content Creator
- **Group size:** 100-2,000 members
- **Platform:** Telegram + WhatsApp
- **Pain:** "What topics are trending? Who are my super fans?"
- **Value:** Analytics + rankings + automated summaries save hours/week
- **Willingness to pay:** $19-39/mo

### 3. Remote Team Lead / Manager
- **Group size:** 10-100 employees
- **Platform:** WhatsApp (Brazil) or Telegram
- **Pain:** "Is the team engaged or burned out? Who needs help?"
- **Value:** Sentiment tracking, quick polls, moderation
- **Willingness to pay:** $39-79/mo

**See full personas:** [15_Personas](15_Personas)

---

## MVP Success Metrics

### Launch Targets (Month 1-3)

| Metric | Target | Measurement |
|--------|--------|-------------|
| **Paying customers** | 10 | Stripe dashboard |
| **MRR** | $380+ | Revenue (20 Starter @ $19 or 10 Plus @ $39) |
| **Active tenants** | 50 (free + paid) | Weekly active users |
| **Week-2 retention** | 70% | Users active in week 2 after signup |
| **Mean flag triage time** | <4 hours | Guardian metrics |
| **Poll participation rate** | 25%+ | Votes / eligible members |

### Viral Growth Metrics

| Metric | Target | Measurement |
|--------|--------|-------------|
| **Summary posts sent** | 500/week | Count of automated posts |
| **SIGMA link clicks** | 10/week | UTM tracking on links |
| **Viral signups** | 2/month | Attribution: clicked SIGMA link |
| **Virality coefficient** | 1.2 | New signups / existing customers |

**See full metrics:** [55_KPI_Metric_Mapping](55_KPI_Metric_Mapping)

---

## MVP Implementation Phases

### Phase 1.1 - Foundation (Weeks 1-6)

**Infrastructure:**
- ✅ Azure setup (PostgreSQL, Functions, Storage, Queues)
- ✅ Telegram connector (webhook + bot API)
- ✅ WhatsApp connector (Business API)
- ✅ Basic authentication (OIDC: Google, GitHub)
- ✅ Multi-tenant isolation
- ✅ GraphQL API with Hot Chocolate

**Features:**
- ✅ Message ingestion & normalization
- ✅ Basic dashboard (7-day view)
- ✅ Basic sentiment analysis
- ✅ User management (RBAC)

**Exit criteria:** Can ingest messages from Telegram + WhatsApp, show basic metrics in portal

---

### Phase 1.2 - Analytics & Engagement (Weeks 7-10)

**Features:**
- ✅ Week-over-week comparisons
- ✅ Top contributors rankings
- ✅ Polls (create + aggregate results)
- ✅ Broadcasts (multi-platform)
- ✅ Guardian basic (rule-based moderation)
- ✅ CSV exports

**Exit criteria:** Customers can create polls, see rankings, moderate content

---

### Phase 1.3 - Viral Growth & Monetization (Weeks 11-12)

**Features:**
- ✅ **Automated summary posts** (daily/weekly/monthly)
- ✅ **White-label addon** (remove SIGMA branding)
- ✅ Summary configuration page
- ✅ Stripe integration (subscriptions + add-ons)
- ✅ Viral tracking (UTM links, click tracking)

**Exit criteria:** Free tier posts branded summaries, paid tier can remove branding

---

### Phase 1.4 - Polish & Launch (Weeks 13-16)

**Activities:**
- Beta testing with 5-10 customers
- Bug fixes & performance optimization
- Documentation (user guides, API docs)
- Landing page + pricing page
- Marketing materials (case studies, demos)

**Launch checklist:**
- [ ] 5+ beta customers actively using
- [ ] No critical bugs
- [ ] Uptime >99.5% for 2 weeks
- [ ] Support response time <24h
- [ ] Payment processing tested (Stripe)
- [ ] Viral loop validated (at least 1 viral signup)

**Exit criteria:** Public launch, open signups, payment processing live

---

## MVP Technical Stack

| Layer | Technology | Purpose |
|-------|------------|---------|
| **Frontend** | React 18, TypeScript, Vite | Portal UI |
| **API** | .NET 10, Hot Chocolate (GraphQL) | Backend API |
| **Database** | PostgreSQL 15 (Azure) | Primary data store |
| **Queue** | Azure Service Bus | Message processing |
| **Storage** | Azure Blob Storage | File storage |
| **Functions** | Azure Functions | Workers (ingest, analytics) |
| **Auth** | OIDC (Google, GitHub, Microsoft) | User authentication |
| **Payment** | Stripe | Subscriptions + add-ons |
| **Monitoring** | Azure App Insights + Sentry | Observability |

**See architecture:** [40_Architecture_Context](40_Architecture_Context), [41_Architecture_Containers](41_Architecture_Containers)

---

## MVP Competitive Positioning

### vs MyGroupMetrics (Primary Competitor)

| Feature | MyGroupMetrics | SIGMA MVP | Winner |
|---------|----------------|-----------|--------|
| **Platforms** | WhatsApp only | Telegram + WhatsApp | ✅ SIGMA |
| **Rankings** | Yes | Yes + engagement score | ✅ SIGMA |
| **Summaries** | Daily (branded) | Daily/Weekly/Monthly + white-label addon | ✅ SIGMA |
| **Sentiment** | No | Yes | ✅ SIGMA |
| **Polls** | No | Yes | ✅ SIGMA |
| **Price** | R$890-2,999/mo ($180-600) | $19-39/mo (R$99-199) | ✅ SIGMA (5x cheaper) |

### vs Combot (Telegram)

| Feature | Combot | SIGMA MVP | Winner |
|---------|--------|-----------|--------|
| **Platforms** | Telegram only | Telegram + WhatsApp | ✅ SIGMA |
| **Analytics** | Basic | Advanced (rankings, sentiment, comparisons) | ✅ SIGMA |
| **Summaries** | No | Yes (automated, posted to groups) | ✅ SIGMA |
| **Price** | $0-20/mo | $0-39/mo | ≈ Similar |

**See full comparison:** [13_Competitor_Playbook](13_Competitor_Playbook)

---

## MVP Go-To-Market

### Target Markets (Geographic)

1. **Brazil** (Primary)
   - 99% WhatsApp adoption
   - Growing tech/education sector (bootcamps)
   - Pricing: R$99-199/mo (localized)
   - Payment: PIX, Boleto, credit card

2. **Australia** (Secondary)
   - 85% WhatsApp adoption
   - Strong education market
   - Pricing: AUD 29-59/mo
   - Payment: Credit cards

### Launch Channels

**Pre-launch (Weeks 1-12):**
- Private beta with 5-10 early customers
- Collect feedback, iterate

**Launch (Week 13):**
- Product Hunt launch
- LinkedIn posts (target: bootcamp instructors, community managers)
- Reddit: r/communitymanager, r/education
- Indie Hackers post

**Post-launch (Weeks 14-24):**
- Webinar: "Analytics for Telegram/WhatsApp Communities"
- Partnership with Gumroad/Hotmart (Brazil creator platforms)
- Case studies (3 customers with measurable results)
- Referral program (10% commission for affiliates)

---

## MVP Risks & Mitigations

| Risk | Impact | Likelihood | Mitigation |
|------|--------|------------|------------|
| **Scope creep (add Ask-DB, ML early)** | High | Medium | Strictly enforce Phase 1 scope, defer to Phase 2 |
| **WhatsApp API costs exceed budget** | Medium | Low | Monitor usage, adjust pricing if needed |
| **Competitors add multi-platform** | High | Medium | Speed to market (launch in 16 weeks), emphasize quality |
| **Low viral coefficient (<1.0)** | High | Medium | Test summary post CTAs, optimize landing page |
| **Customer confusion (too many features)** | Medium | Medium | Clear tier differentiation, focus marketing on top 3 features |
| **Telegram/WhatsApp API changes** | High | Low | Monitor API changelogs, maintain good relationships with platforms |

---

## MVP Decision Log

### Why Telegram + WhatsApp (not Slack/Discord)?

**Reasons:**
1. ✅ **Market opportunity:** Brazil (99% WhatsApp), tech communities (Telegram)
2. ✅ **Less competition:** MyGroupMetrics (WhatsApp only), Combot (Telegram only)
3. ✅ **Lower hanging fruit:** APIs are stable, well-documented
4. ✅ **Target personas:** Educators, community managers (use these platforms more than Slack)

**Trade-off:** Slack/Discord have corporate budgets, but also more competition

### Why Rankings/Summaries in Phase 1 (not Ask-DB)?

**Reasons:**
1. ✅ **Competitive parity:** MyGroupMetrics has rankings/summaries (we MUST match)
2. ✅ **Viral loop:** Free tier summaries drive signups (Ask-DB doesn't)
3. ✅ **Simpler to build:** Rankings = SQL queries. Ask-DB = vector embeddings, RAG complexity
4. ✅ **Customer validation:** Beta customers said "I need to know who's engaged" (immediate need)

**Trade-off:** Ask-DB is more differentiated, but Phase 2 is fine (validates market first)

### Why White-label Addon (not included in base)?

**Reasons:**
1. ✅ **Viral vs monetization:** Free tier NEEDS branding for viral growth
2. ✅ **Price segmentation:** Serious creators ($15/mo) vs casual users (free)
3. ✅ **Competitive advantage:** MyGroupMetrics doesn't offer white-label at all

---

## MVP Dependencies & Blockers

### External Dependencies

| Dependency | Status | Risk | Mitigation |
|------------|--------|------|------------|
| **Telegram Bot API** | Stable | Low | - |
| **WhatsApp Business API** | Stable, but costs $ | Medium | Monitor usage, cap at 50k messages/tenant |
| **Azure availability** | High | Low | Multi-region failover (if needed Phase 2) |
| **Stripe (payments)** | Stable | Low | - |
| **OpenAI API** (sentiment) | Stable, but costs $ | Medium | Use basic sentiment first, upgrade Phase 2 |

### Internal Blockers (Pre-launch)

- [ ] Design: Portal UI mockups (needed by Week 3)
- [ ] Legal: Terms of Service, Privacy Policy (needed by Week 10)
- [ ] Marketing: Landing page copy (needed by Week 12)
- [ ] Support: Documentation + FAQs (needed by Week 14)

---

## MVP Exit Criteria (Ready for Phase 2)

### Must Have (Hard Requirements)

- ✅ **10+ paying customers** (validation of willingness to pay)
- ✅ **$380+ MRR** (breakeven + growth)
- ✅ **70%+ Week-2 retention** (product-market fit signal)
- ✅ **Stable platform** (99%+ uptime for 2 weeks)
- ✅ **Viral loop working** (≥1 signup from SIGMA link per week)

### Should Have (Soft Requirements)

- 🎯 **Mean triage time <4h** (Guardian is useful)
- 🎯 **Poll participation >25%** (engagement feature is working)
- 🎯 **NPS >30** (customers are satisfied)
- 🎯 **<1 support ticket per 5 customers** (product is intuitive)

### Phase 2 Trigger

Once MVP exit criteria met → Invest in Phase 2:
- Ask-DB (Living RAG)
- Guardian ML
- Embeddable SDK
- Advanced analytics

---

## Quick Reference Links

**New Features (Created in this Sprint):**
- [Automated Summary Posts Playbook](89f_Playbook_Summary_Posts)
- [Summary Settings Page](PG_TW_88_Summary_Settings)
- [Top Contributors & Rankings](PG_TW_40_Top_Contributors)
- [Embeddable SDK](47b_SDK_Embeddable_Widgets) *(Phase 2)*
- [LNHub Integration Vision](99_Future_State/127_Integration_LNHub_LMS) *(Phase 3+)*

**Core Documentation:**
- [Pricing Model](17_Pricing_Model) - Tiers, add-ons, bundles
- [Strategy & Phasing](16_Strategy_Phasing) - Phase overview
- [Business Overview](10_Business_Overview) - Vision, market, competition
- [Personas](15_Personas) - Target customers
- [Requirements](30_Requirements_FR_and_NFR) - FR/NFR specifications
- [Competitor Playbook](13_Competitor_Playbook) - Counter-messaging

**Technical:**
- [Architecture Context](40_Architecture_Context) - System overview
- [Architecture Containers](41_Architecture_Containers) - Components
- [Connectors Deep Dive](62a_Connectors_WhatsApp_Telegram) - Platform details

---

← **Back:** [Home](Home)
↑ **Up:** [Documentation Guide](00_documentation_guide)
→ **Next:** [Business Overview](10_Business_Overview)