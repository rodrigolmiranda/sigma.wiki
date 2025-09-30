# Scenario: Guardian Moderation with Media Intelligence

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** TO-BE (Future State)

## Scenario Overview

**Persona:** Priya - Conference Organizer
**Event:** TechBrasil Conference 2025
**Platforms:** Telegram (2,000 attendees) + YouTube Live (keynote streams)
**Duration:** 3 days (pre-event + event + post-event)
**Goal:** Moderate 2,000-person live chat + YouTube comments in real-time. Zero inappropriate content. Capture photo/video insights.

---

## The Challenge

**Event:** 2-day tech conference
- **1,200 in-person attendees**
- **800 remote attendees** (watching streams)
- **Telegram group:** All attendees (questions, networking)
- **YouTube Live:** 3 concurrent streams (keynotes, workshops, panels)

**Moderation nightmare:**
- 2,000 people chatting simultaneously
- Mix of Portuguese + English
- Photos shared (selfies, slides, memes, some inappropriate)
- Videos posted (event clips, but also spam)
- High-stakes: Sponsors watching, brand reputation at risk

**Before SIGMA:** Priya + 2 volunteer moderators manually watching chat 12 hours/day. Always miss stuff.

---

## Day -1: Pre-Event Setup (with SIGMA)

### Setup (10 minutes):
1. Connect SIGMA bot to Telegram group
2. Connect YouTube channels (3 streams)
3. Configure Guardian moderation rules:
   - Flag NSFW images (auto)
   - Flag toxic language (pt-BR + en)
   - Flag spam patterns (repeated links)
   - Flag off-topic political content
4. Enable Media Intelligence add-on
5. Done.

### Guardian Rules Configured:
```
🛡️ Moderation Rules Active:

Content Filters:
✅ NSFW Image Detection (AI visual analysis)
✅ Toxic Language (pt-BR keywords + sentiment)
✅ Spam Detection (repeated messages, links)
✅ Political Content (flag for review)
✅ Harassment (personal attacks, doxxing)

Media Analysis:
✅ OCR Text Extraction (screenshots with text)
✅ Logo/Brand Detection (sponsor tracking)
✅ Scene Classification (event vs random)
✅ Video Transcription (auto-caption)

Actions:
• Auto-flag for review (don't auto-delete—human approval needed)
• Notify moderator team (Priya + 2 volunteers)
• Log all flags (audit trail)
```

---

## Day 1: Event Begins

### 9:00 AM - Keynote Starts

**Telegram activity explodes:** 50 messages/minute

**Photos shared:**
- Attendee selfies (15 photos)
- Keynote slide screenshots (8 photos)
- Sponsor booth photos (5 photos)
- 1 meme (harmless)
- **1 inappropriate image** (someone's prank)

**SIGMA Guardian detects:**
```
🚨 Content Flag #001

Type: NSFW Image Detected
Severity: HIGH
Platform: Telegram
User: @anonymous_user_4523 (masked ID)
Timestamp: 09:14:23
Context: Posted during keynote session

Image Analysis:
• NSFW confidence: 94%
• Contains: [redacted - inappropriate content]
• Similar to: spam patterns

Suggested Action:
• Remove message
• Warn user
• Ban if repeat offender

[Approve Removal] [False Positive] [View Context]
```

**Priya's action:**
1. Reviews flag on mobile (takes 10 seconds)
2. Confirms: Yes, inappropriate
3. Clicks "Approve Removal"
4. Message deleted in Telegram
5. User gets auto-warning: "Content removed - violates community guidelines"

**Time to resolution:** 45 seconds (vs 10+ minutes if manually spotted)

**Impact:** Sponsor rep in Telegram didn't even see inappropriate content. Brand safe.

---

### 10:30 AM - Photo Intelligence in Action

SIGMA dashboard shows:

```
📸 Media Intelligence Summary (Last Hour)

Images Analyzed: 47
Categories:
• 👥 Selfies/Group Photos: 22 (47%)
• 📊 Presentation Slides: 15 (32%)
• 🏢 Sponsor Booths: 8 (17%)
• 🎉 Memes/Social: 2 (4%)

Text Extracted (OCR):
• "Microservices Architecture" (mentioned in 8 slide photos)
• "AWS Lambda Performance" (mentioned in 5 slide photos)
• Sponsor logos detected: AWS (5x), MongoDB (3x), Docker (2x)

Trending Visual Topics:
1. Backend architecture diagrams
2. Performance benchmarks
3. AWS service comparisons

⚠️ Flagged: 1 NSFW image (removed)
✅ All other content: Safe
```

**Insight for Priya:**
- Most popular session topic: Microservices (based on slide photos shared)
- Sponsors getting visibility: AWS (5 logos), MongoDB (3), Docker (2)
- Action: Thank sponsors, share metrics post-event

---

### 2:00 PM - Video Moderation (YouTube Live)

Workshop session has Q&A. YouTube live chat active (500 viewers).

**Someone posts spam video link in Telegram:**
> "Check out this amazing tutorial! [suspicious-link.com/video]"

**SIGMA Guardian:**
```
🚨 Spam Detection #008

Type: Suspicious Link
Platform: Telegram
Link: suspicious-link.com/video
User: @spam_account_9482

Analysis:
• URL not whitelisted
• User posted same link 3 times in 5 minutes
• Similar to known spam patterns
• Sentiment analysis: Commercial/promotional

Suggested Action: Remove + warn user

[Approve] [Whitelist Domain] [Dismiss]
```

**Priya:** Approves removal. Link deleted. User warned.

---

### 4:00 PM - Sentiment Tracking

SIGMA shows real-time sentiment during panel discussion:

```
😊 Audience Sentiment (Live)

Current Panel: "Future of AI in Brazil"

Telegram sentiment (last 15 min):
😊 Positive: 68%
😐 Neutral: 22%
😤 Negative: 10%

YouTube chat sentiment:
😊 Positive: 72%
😐 Neutral: 20%
😤 Negative: 8%

Trending reactions:
👍 "Great points about AI ethics" (45 mentions)
🔥 "Demo was impressive" (32 mentions)
❓ "When will slides be shared?" (18 mentions)

⚠️ Minor frustration detected:
"Audio quality issues" (mentioned 8 times)

Recommendation: Alert AV team about audio
```

**Priya's action:**
1. Sees audio quality complaints
2. Alerts AV team via walkie-talkie
3. Fixed in 2 minutes
4. Sentiment returns to 75% positive

**Impact:** Caught technical issue from audience feedback (real-time), fixed immediately.

---

## Day 2: Photo/Video Summary

### Morning Recap:

SIGMA generates daily summary:

```
📊 Day 1 Media Summary

Photos Shared: 147
• Event moments: 89 (61%)
• Presentation slides: 38 (26%)
• Sponsor content: 15 (10%)
• Flagged (removed): 5 (3%)

Videos Shared: 23
• Keynote clips: 12 (52%)
• Workshop demos: 7 (30%)
• Sponsor videos: 3 (13%)
• Flagged (spam): 1 (4%)

Text Extracted from Images (OCR):
Top topics from slide screenshots:
1. "Kubernetes scaling" (mentioned 15 times)
2. "Microservices patterns" (mentioned 12 times)
3. "GraphQL vs REST" (mentioned 9 times)

Video Transcriptions:
• 12 keynote clips transcribed (total: 47 minutes)
• Top keywords: "AI", "machine learning" (89 mentions)
• Sentiment: 85% positive

Brand/Logo Tracking:
• AWS: 12 appearances
• MongoDB: 8 appearances
• Docker: 6 appearances

Moderation Stats:
• Total flags: 18
• NSFW images: 5 (removed)
• Spam: 7 (removed)
• Toxic language: 4 (warned users)
• False positives: 2 (approved by moderators)

Moderator workload: 32 minutes total (vs 6+ hours manual)
```

**Priya shares this with sponsors:** "Your logos appeared 12 times in attendee photos. Great visibility!"

---

## Day 3: Post-Event Knowledge Capture

### Promoting Valuable Content:

During Q&A session, an attendee asks great question:
> "@speaker: How do you handle database migrations in microservices?"

**Speaker's detailed answer:**
> "Great question! Here's our approach: [3-paragraph technical answer with code examples]"

**Reactions:** 👍 89 | ❤️ 34 | 🔥 28

**SIGMA detects:**
```
📌 High-Value Content Detected

Message from @keynote_speaker (1 hour ago)
Content: Technical answer about database migrations
Reactions: 151 total
Quality score: 9.6/10

This could be valuable for:
• Event recap blog post
• Knowledge base article
• FAQ section on website

[Promote to Blog] [Save to FAQ] [Create Article]
```

**Priya's action:**
1. Clicks "Promote to Blog"
2. SIGMA auto-formats as blog post draft
3. Priya reviews, adds header image
4. Published: "Top Technical Q&A from TechBrasil 2025"

**Result:**
- Blog post published same day (vs weeks of manual editing)
- Includes 15 promoted Q&A exchanges
- Auto-cites speakers with permission
- Sponsors love it (great content marketing)

---

## Final Results

### Moderation Stats (3 days):

| Metric | Before SIGMA (Manual) | With SIGMA | Improvement |
|--------|----------------------|------------|-------------|
| Moderator hours | 36 hours (3 people × 12 hrs) | 4 hours total | 89% reduction |
| Inappropriate content removed | ~5 (probably missed more) | 18 (all caught) | 100% coverage |
| Response time (flag → action) | 10-30 minutes | 30-90 seconds | 95% faster |
| False positives | N/A (manual is subjective) | 2 out of 18 (11%) | Acceptable |
| Brand risk incidents | 2 (sponsors complained) | 0 (all caught early) | 100% safe |

### Media Intelligence Value:

| Insight | Business Value |
|---------|----------------|
| Sponsor logo tracking (12 AWS, 8 MongoDB, 6 Docker) | $15k sponsor satisfaction (they got visibility proof) |
| Top session topics (Kubernetes, Microservices, GraphQL) | Plan next year's agenda based on data |
| Video transcriptions (47 minutes of keynotes) | Created searchable content library |
| Photo sentiment (85% positive event moments) | Marketing material for next year |
| Promoted Q&A (15 technical answers) | Blog post published (500+ views in week 1) |

### Cost Savings:

**Before SIGMA:**
- Hire 2 extra moderators: $1,200 (3 days × $400/day)
- Risk of brand damage: Incalculable (but sponsors complained twice last year)
- Manual content creation: 20 hours post-event (blog posts, recaps)

**With SIGMA:**
- Cost: $99 (1 month, includes event)
- Moderator cost: $400 (just Priya + auto-moderation)
- Content creation: 4 hours (AI did heavy lifting)

**Savings:** $1,120 + brand safety + faster content
**ROI:** 11x immediate return + long-term brand value

---

## Technical Implementation

### Real-Time Image Moderation Flow

```mermaid
sequenceDiagram
    participant User
    participant Telegram
    participant SIGMA
    participant Vision AI
    participant Guardian
    participant Priya

    User->>Telegram: Posts image
    Telegram->>SIGMA: Image + metadata
    SIGMA->>Vision AI: Analyze image
    Vision AI-->>SIGMA: NSFW score (94%)

    alt Score > 90%
        SIGMA->>Guardian: Flag as HIGH severity
        Guardian->>Priya: Mobile notification
        Priya->>Guardian: Approve removal
        Guardian->>Telegram: Delete message
        Guardian->>User: Warning DM
    else Score 60-90%
        SIGMA->>Guardian: Flag for review (MEDIUM)
        Note over Guardian: Queue for moderator
    else Score < 60%
        SIGMA->>SIGMA: Log as safe
        Note over SIGMA: No action needed
    end
```

---

### Video Transcription + OCR Pipeline

```mermaid
graph LR
    Image[Image Shared] -->|Upload| OCR[OCR Engine]
    Video[Video Shared] -->|Upload| Transcript[Speech-to-Text]

    OCR -->|Extract Text| NLP[NLP Analysis]
    Transcript -->|Extract Words| NLP

    NLP -->|Keywords| Topics[Topic Detection]
    NLP -->|Brands| Logos[Logo Recognition]
    NLP -->|Sentiment| Mood[Mood Analysis]

    Topics -->|Dashboard| Insights
    Logos -->|Dashboard| Insights
    Mood -->|Dashboard| Insights[Priya's Dashboard]
```

---

## Key Features Showcased

| Feature | Use Case | Impact |
|---------|----------|--------|
| **Guardian (Auto-Moderation)** | Flagged 18 inappropriate items in real-time | 89% time savings. Zero brand risk incidents. |
| **Media Intelligence** | Analyzed 147 photos + 23 videos. Extracted text, logos, sentiment. | Sponsor metrics + content insights. $15k value. |
| **Sentiment Analysis** | Tracked live audience mood. Caught audio quality issues. | Fixed technical problem in 2 min (vs going unnoticed). |
| **Living RAG** | Promoted 15 Q&A exchanges → blog post | Published same day (vs weeks manual work). |
| **Video Transcription** | 47 min of keynotes → searchable text | Created content library for future reference. |
| **Multi-Platform** | Telegram + YouTube Live in one dashboard | No platform switching. Unified moderation. |

---

## Lessons Learned

1. **Human-in-the-Loop moderation is essential**
   - AI flagged 18 items, 2 were false positives (11%)
   - Priya's review took 10 sec per flag → still 89% time savings
   - Full automation = risky. AI + human = perfect.

2. **Real-time sentiment = early problem detection**
   - Audio quality issue caught in 2 minutes (from chat sentiment)
   - Manual: Would've taken 30+ min or gone unnoticed
   - Happy attendees = better reviews = more registrations next year

3. **Photo/video intelligence has hidden value**
   - Not just moderation (removing bad stuff)
   - Also insights (what topics trending? sponsor visibility?)
   - Marketing team loved sponsor logo tracking data

4. **Living RAG turns events into evergreen content**
   - Best Q&A exchanges promoted → blog post → SEO traffic
   - Traditional: Event ends, knowledge evaporates
   - With SIGMA: Event becomes permanent content asset

5. **Brand safety ROI is hard to quantify but huge**
   - Last year: 2 sponsors complained about inappropriate chat
   - This year: 0 complaints (everything caught early)
   - Retaining 1 sponsor = $10-50k value

---

← **Back:** [Scenario: Company Internal Team](120_Scenario_Company_Internal_Team)
↑ **Up:** [Home](Home)
→ **Next:** [Media Processing Architecture](122_Media_Processing_Architecture)