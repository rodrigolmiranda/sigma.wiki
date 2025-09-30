# Connectors Deep Dive — WhatsApp & Telegram

> **Status:** Active
> **Owner:** Architecture Team
> **Last updated:** 2025-09-30
> **Scope:** AS-IS


## Purpose

**Simple explanation:** How SIGMA connects to WhatsApp and Telegram, why these platforms matter, and how we handle their differences.

---

## Why These Platforms?

### Market Reality

| Region | WhatsApp Adoption | Telegram Adoption | Why It Matters |
|--------|-------------------|-------------------|----------------|
| **Brazil** | 99% | 38% (growing) | Dominant communication platforms. Not Slack. Not email. |
| **Australia** | 85% | 25% | WhatsApp for personal/small business. Telegram for tech/crypto. |
| **India** | 96% | 22% | WhatsApp is THE communication layer. |
| **Europe** | 75% | 35% | Telegram popular in tech/privacy-conscious communities. |
| **US** | 25% | 10% | Lower (iMessage/SMS dominant), but growing in specific niches. |

**Bottom line:** If you're targeting Brazil, Australia, India, or global tech communities, WhatsApp + Telegram are NON-NEGOTIABLE.

---

## Platform Comparison (Technical Reality)

| Feature | Telegram | WhatsApp | Notes |
|---------|----------|----------|-------|
| **Bot API Richness** | ⭐⭐⭐⭐⭐ | ⭐⭐ | Telegram = rich interactions. WhatsApp = basic text + buttons. |
| **Group Size** | 200,000 members | 1,024 members | Telegram = massive communities. WhatsApp = smaller groups. |
| **Native Polls** | ✅ Rich (multiple choice, quiz mode) | ✅ Basic (one question) | Telegram wins. |
| **Reactions** | ✅ Custom emojis | ✅ Basic emojis | Both have reactions (good for sentiment). |
| **Media Handling** | ✅ Large files (2GB), albums | ✅ Limited (100MB), no albums | Telegram = better media. |
| **Bot Callbacks** | ✅ Inline buttons, deep links | ❌ Limited (text parsing) | Telegram = interactive. WhatsApp = basic. |
| **Message Editing** | ✅ Yes | ❌ No (delete only) | Telegram allows edits. |
| **Webhooks** | ✅ Yes | ✅ Yes (Business API) | Both support webhooks. |
| **Authentication** | Bot token | Business API + WhatsApp Business Account | WhatsApp = more complex setup. |
| **Cost** | FREE | Paid (Business API pricing) | WhatsApp charges per conversation. |

**Winner:** Telegram for features. WhatsApp for reach (99% in Brazil).

**SIGMA strategy:** Support both. Telegram = full features. WhatsApp = core analytics + basic engagement.

---

## Integration Architecture

### Telegram Integration (Phase 1 - Full Support)

**Setup:**
1. Create Telegram bot via @BotFather
2. Get bot token
3. Add bot to group as admin
4. SIGMA starts receiving messages via webhook

**What SIGMA captures:**
- ✅ All text messages (with sender, timestamp, thread context)
- ✅ Reactions (👍❤️🔥 etc.) → Sentiment + promotion triggers
- ✅ Photos/videos/documents → Media intelligence
- ✅ Voice messages → Transcription (optional)
- ✅ Polls (Telegram native) → Results aggregation
- ✅ Inline button clicks → Engagement tracking
- ✅ User joins/leaves → Churn tracking

**What SIGMA can do:**
- ✅ Post messages (text, markdown, HTML)
- ✅ Create polls (multiple choice, quiz, anonymous)
- ✅ Send inline buttons (for interactive actions)
- ✅ Pin messages (highlight important info)
- ✅ Delete messages (moderation)
- ✅ Ban/mute users (Guardian moderation)

**Technical flow:**
```mermaid
sequenceDiagram
    participant User
    participant Telegram
    participant Webhook
    participant SIGMA
    participant DB

    User->>Telegram: Sends message
    Telegram->>Webhook: POST /telegram/webhook
    Webhook->>SIGMA: Parse message
    SIGMA->>DB: Store message
    SIGMA->>SIGMA: Analyze (sentiment, topics)
    SIGMA->>SIGMA: Check Guardian rules

    alt Moderation flag
        SIGMA->>Telegram: Delete message
        SIGMA->>User: Warning DM
    else Normal message
        SIGMA->>Dashboard: Update analytics
    end
```

**API Example (Telegram Bot API):**
```json
// Incoming message from Telegram
{
  "update_id": 123456,
  "message": {
    "message_id": 789,
    "from": {
      "id": 987654321,
      "is_bot": false,
      "first_name": "João",
      "username": "joao_dev"
    },
    "chat": {
      "id": -100123456789,
      "type": "supergroup",
      "title": "JavaScript Bootcamp 2025"
    },
    "date": 1704067200,
    "text": "How do I deploy to Vercel?",
    "entities": []
  }
}

// SIGMA Response (if Ask-DB enabled)
{
  "chat_id": -100123456789,
  "text": "Based on Pedro's answer from Week 2:\n\n**Vercel Deployment Steps:**\n1. Check package.json...",
  "reply_to_message_id": 789,
  "parse_mode": "Markdown"
}
```

---

### WhatsApp Integration (Phase 1 - Beta/Limited)

**Setup:**
1. Create Facebook Developer account
2. Set up WhatsApp Business API account
3. Verify business
4. Configure webhook
5. Add SIGMA webhook URL
6. Get access token

**What SIGMA captures:**
- ✅ Text messages (with sender, timestamp)
- ✅ Reactions (👍❤️ etc.) → Sentiment
- ✅ Photos/videos → Media intelligence
- ✅ Voice messages → Transcription
- ❌ Native polls (WhatsApp polls are read-only via API)
- ❌ Inline buttons (WhatsApp has limited button support)

**What SIGMA can do:**
- ✅ Send messages (text, markdown)
- ✅ Send buttons (up to 3 reply buttons)
- ✅ Send list messages (dropdown menus)
- ✅ Send media (images, videos, documents)
- ✅ Create polls (SIGMA simulates with numbered options + emoji parsing)
- ⚠️ Limited moderation (can't delete others' messages in groups)

**Key limitation:** WhatsApp Business API doesn't allow bots to delete messages in groups (only admins via phone app). SIGMA flags for manual review.

**Technical flow:**
```mermaid
sequenceDiagram
    participant User
    participant WhatsApp
    participant Webhook
    participant SIGMA
    participant DB

    User->>WhatsApp: Sends message
    WhatsApp->>Webhook: POST /whatsapp/webhook
    Webhook->>SIGMA: Parse message
    SIGMA->>DB: Store message
    SIGMA->>SIGMA: Analyze (sentiment, topics)

    alt Moderation flag
        SIGMA->>Dashboard: Alert moderator
        Note over SIGMA: Can't auto-delete in groups
    else Normal message
        SIGMA->>Dashboard: Update analytics
    end
```

**API Example (WhatsApp Business API):**
```json
// Incoming message from WhatsApp
{
  "object": "whatsapp_business_account",
  "entry": [{
    "changes": [{
      "value": {
        "messaging_product": "whatsapp",
        "contacts": [{
          "profile": {"name": "Maria Silva"},
          "wa_id": "5511987654321"
        }],
        "messages": [{
          "from": "5511987654321",
          "id": "wamid.ABC123",
          "timestamp": "1704067200",
          "type": "text",
          "text": {"body": "Como faço deploy no Vercel?"}
        }]
      }
    }]
  }]
}

// SIGMA Response (buttons)
{
  "messaging_product": "whatsapp",
  "to": "5511987654321",
  "type": "button",
  "body": {
    "text": "Baseado na resposta do Pedro:\n\n1. Verifique package.json...\n\nPrecisa de mais detalhes?"
  },
  "action": {
    "buttons": [
      {"type": "reply", "reply": {"id": "yes", "title": "Sim, me ajuda"}},
      {"type": "reply", "reply": {"id": "no", "title": "Entendi, obrigado"}}
    ]
  }
}
```

---

## Feature Support Matrix

| Feature | Telegram | WhatsApp | Implementation |
|---------|----------|----------|----------------|
| **Message Ingestion** | ✅ Full | ✅ Full | Webhook → SIGMA |
| **Sentiment Analysis** | ✅ Yes | ✅ Yes | NLP on message text + reactions |
| **Photo/Video Intelligence** | ✅ Full (OCR, Vision AI, transcription) | ✅ Full | Vision AI + Whisper API |
| **Polls** | ✅ Native support | ⚠️ Simulated (numbered options) | Telegram: API. WhatsApp: Parse "1, 2, 3" responses |
| **Broadcasts** | ✅ Full | ✅ Full | Send to all members |
| **Living RAG (Ask-DB)** | ✅ Full | ✅ Full | AI responds in chat |
| **Content Moderation** | ✅ Auto-delete | ⚠️ Alert only (no delete) | Telegram: Bot admin. WhatsApp: Manual |
| **Reaction Tracking** | ✅ Custom emojis | ✅ Basic emojis | Both track for sentiment + promotion |
| **Deep Links** | ✅ `t.me/bot?start=...` | ❌ Limited | Telegram: Rich. WhatsApp: No |
| **Inline Keyboards** | ✅ Yes | ⚠️ Limited (reply buttons) | Telegram: Full. WhatsApp: 3 buttons max |

---

## Use Case Recommendations

### When to Use Telegram:
✅ **Best for:**
- Tech communities (developers, crypto, startups)
- Large groups (100-2,000+ members)
- Rich interactions (polls, quizzes, inline buttons)
- Education (bootcamps, courses with interactive content)
- Events (conferences with live Q&A)

✅ **Why:** Full API, free, supports large groups, rich features.

---

### When to Use WhatsApp:
✅ **Best for:**
- Brazilian market (99% adoption)
- Small-medium groups (10-500 members)
- Customer support (VIP customer groups)
- Local communities (neighborhood, parents, fitness)
- Non-technical users (everyone has WhatsApp)

✅ **Why:** Ubiquitous, trusted, personal feel.

⚠️ **Limitations:** 1,024 member cap, basic bot features, paid API.

---

## Brazilian Market Strategy

### Why WhatsApp Matters in Brazil:

**Stats:**
- 99% smartphone owners have WhatsApp
- 165 million active users (76% of population)
- Primary communication tool (above SMS, phone calls)
- Business use: 73% of SMBs use WhatsApp for customer service

**Competitive advantage:**
- MyGroupMetrics (main BR competitor) = WhatsApp ONLY
- SIGMA = WhatsApp + Telegram + Slack + Discord
- We win on flexibility

**Pricing psychology:**
- WhatsApp Business API costs $0.005-0.009 per conversation
- SIGMA packages this into flat subscription
- Brazilians prefer flat pricing (avoid surprises)

**Payment methods:**
- PIX (instant bank transfer, 75% of Brazilians use it)
- Boleto (invoice payment, 40% use)
- Credit card (international users)

**Localization:**
- pt-BR language support (Brazilian Portuguese, not EU Portuguese)
- R$ pricing (not $USD)
- Gumroad/Hotmart distribution (popular in BR creator economy)

---

## Telegram in Education/Tech (Brazil & Australia)

### Why Telegram matters:

**Brazil:**
- 38% adoption (63 million users)
- **Growing fast in tech/education:** Bootcamps, developer communities, crypto groups
- Reason: Free, no phone number sharing, large groups

**Australia:**
- 25% adoption (6.5 million users)
- Popular in: Crypto, privacy-focused communities, remote teams

**Use cases:**
- JavaScript bootcamps (200-500 students per cohort)
- Startup accelerators (batch cohorts)
- Open-source communities
- Conference attendees (2,000+ groups)

**SIGMA advantage:**
- Telegram-first feature set (rich polls, inline buttons, large groups)
- Competitor (Combot) = Telegram only, basic features
- We win on advanced analytics (sentiment, Living RAG, media intelligence)

---

## Technical Implementation Details

### Message Storage (Privacy-First)

**What we store:**
```json
{
  "message_id": "msg_abc123",
  "tenant_id": "tenant_xyz",
  "platform": "telegram",
  "chat_id": "-100123456789",
  "user_id_hash": "sha256(user_id + tenant_salt)", // Hashed, not raw
  "timestamp": "2025-09-30T10:15:00Z",
  "message_text_encrypted": "...", // AES-256 encrypted
  "sentiment_score": 0.72, // -1 to +1
  "topics": ["deployment", "vercel"],
  "reactions": [{"emoji": "👍", "count": 5}],
  "media_type": "photo", // if applicable
  "media_analysis": {"ocr_text": "...", "nsfw_score": 0.02}
}
```

**What we DON'T store:**
- Raw phone numbers (hashed)
- Unencrypted message content
- Personal identifiers (LGPD/GDPR compliant)

**Retention:**
- Default: 90 days
- Configurable: 30/60/90/180/365 days
- Delete on request: 24-hour full wipe

---

### Media Processing Pipeline

```mermaid
graph TB
    Upload[Photo/Video Uploaded] -->|Webhook| SIGMA
    SIGMA -->|Store| S3[Azure Blob Storage]
    SIGMA -->|Enqueue| Queue[Azure Queue]

    Queue -->|Job| Vision[Vision AI Worker]
    Queue -->|Job| Whisper[Whisper AI Worker]
    Queue -->|Job| OCR[OCR Worker]

    Vision -->|NSFW Score| Guardian[Guardian Module]
    Vision -->|Scene Type| Analytics
    OCR -->|Text Content| RAG[Living RAG]
    Whisper -->|Transcript| RAG

    Guardian -->|Flag if >90%| Moderator
    Analytics -->|Aggregate| Dashboard
    RAG -->|Index| Search[AI Q&A]
```

**Processing times:**
- Photo OCR: ~1-2 seconds
- NSFW detection: ~1 second
- Video transcription: ~Real-time (1 min video = 1 min processing)

**Costs (per 1,000 items):**
- OCR: $1.50 (Google Vision API)
- NSFW: $1.50 (Azure Content Safety)
- Transcription: $0.60 (Whisper API)
- Total: ~$3.60 per 1,000 media items

**Included in Media Intelligence add-on ($10/mo).**

---

## Setup Guides (User-Facing)

### Telegram Setup (2 minutes):

1. Open Telegram, search @BotFather
2. Type `/newbot`
3. Name your bot: "MyGroup SIGMA Bot"
4. Copy bot token: `123456789:ABCdef...`
5. Add bot to your group
6. Make bot an admin (Settings → Administrators → Add)
7. Paste token in SIGMA dashboard
8. Done. Analytics start immediately.

---

### WhatsApp Setup (10 minutes):

⚠️ **Requires WhatsApp Business API** (not regular WhatsApp app)

1. Sign up at Facebook Developers
2. Create WhatsApp Business Account
3. Verify your business (requires business documents)
4. Add phone number for bot
5. Configure webhook URL (SIGMA provides this)
6. Get access token
7. Paste token in SIGMA dashboard
8. Add bot to WhatsApp group
9. Done.

**Note:** WhatsApp setup is more complex (business verification takes 1-3 days). Telegram is instant.

---

## Roadmap (Future Enhancements)

### Phase 2 (Q2 2025):
- ✅ WhatsApp Communities support (new feature, up to 5,000 members)
- ✅ Telegram Mini Apps (in-chat interactive apps)
- ✅ Better poll simulation on WhatsApp (parse natural language responses)

### Phase 3 (Q3 2025):
- ✅ WhatsApp Flows (structured messages, like forms)
- ✅ Telegram Stars (monetization for premium features)
- ✅ Multi-language sentiment (pt-BR, en, es, fr)

---

## Competitive Comparison

| Competitor | Telegram Support | WhatsApp Support | Our Advantage |
|------------|------------------|------------------|---------------|
| **MyGroupMetrics** | ❌ No | ✅ Yes (WhatsApp only) | We have both + advanced features |
| **Combot** | ✅ Yes (Telegram only) | ❌ No | We have WhatsApp + multi-platform |
| **Native Analytics** | ⚠️ Basic bot stats | ❌ None | We have sentiment, RAG, media intelligence |
| **SIGMA** | ✅ Full support | ✅ Full support | Only solution with both + advanced analytics |

---

## Key Takeaways

1. **Telegram = Rich features. WhatsApp = Reach.**
   - Telegram: Best API, largest groups, interactive
   - WhatsApp: 99% Brazil adoption, universal

2. **Support both = competitive advantage**
   - MyGroupMetrics: WhatsApp only (limited)
   - Combot: Telegram only (niche)
   - SIGMA: Both (we win)

3. **Brazilian market = WhatsApp mandatory**
   - 99% adoption, primary business tool
   - PIX/Boleto payment, pt-BR localization
   - Flat pricing (avoid surprises)

4. **Tech/education = Telegram strong**
   - Bootcamps, startups, conferences
   - Large groups (200-2,000 members)
   - Rich interactions (polls, quizzes)

5. **Media intelligence = universal value**
   - Both platforms: Photo/video analysis
   - OCR, NSFW detection, transcription
   - Works the same on Telegram + WhatsApp

---

← **Back:** [Integrations Catalogue](62_Integrations_Catalogue)
↑ **Up:** [Home](Home)
→ **Next:** [Platform Comparison Matrix](62b_Platform_Comparison_Matrix)