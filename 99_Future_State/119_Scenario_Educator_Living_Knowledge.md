# Scenario: Educator with Living Knowledge Base

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-30
> **Scope:** TO-BE (Future State)


## Scenario Overview

**Persona:** João - JavaScript Bootcamp Instructor
**Platform:** Telegram (300 students) + YouTube (tutorial videos) + Blog (weekly posts)
**Duration:** 12 weeks (one cohort cycle)
**Goal:** Stop answering the same questions forever. Build a living knowledge base that grows automatically.

---

## The Problem (Week 1 - Before SIGMA)

### João's Typical Day:
- **8am:** Wake up to 47 Telegram messages
  - "How do I deploy to Vercel?" (asked for the 12th time this cohort)
  - "What's the difference between `let` and `const`?" (asked every cohort)
  - "Where's the repo link again?" (shared 5 times already)

- **10am:** Spent 90 minutes answering questions (manually)
- **2pm:** Posted YouTube tutorial about async/await
- **4pm:** Student asks about async/await (didn't watch the video)
- **6pm:** Writes detailed answer in chat (takes 15 minutes)
  - Gets 47 👍 reactions
  - Everyone thanks him
  - **Tomorrow:** Answer is buried. Gone forever.

### The Cost:
- ⏱️ **8 hours/week** answering repeat questions
- 😞 **3 students drop out** (fell behind, too embarrassed to ask questions)
- 📚 **Knowledge evaporates** (100+ great explanations lost in chat history)
- 🔄 **Next cohort:** Do it all again

---

## The Solution (Week 1 - With SIGMA)

### Setup (2 minutes):
1. João adds SIGMA bot to Telegram group
2. Connects YouTube channel (RSS feed)
3. Connects blog (WordPress RSS)
4. Done.

### SIGMA Dashboard (First Look):
```
📊 Last 24 Hours
- 89 messages (↑12% vs yesterday)
- 47 active students (65% of cohort)
- Sentiment: 😊 Positive (72%) | 😐 Neutral (20%) | 😤 Frustrated (8%)
- Media: 12 code screenshots shared, 2 error message photos
- Top topic: "deployment" (mentioned 15 times)
```

**Insight:** "deployment" is trending + 8% frustration = Students are stuck on deployment.

---

## Week 2: The Magic Happens

### Monday Morning:
João opens SIGMA dashboard:

```
🚨 Content Promotion Suggestion

Message from @pedro (yesterday 3pm):
"Here's how I fixed the Vercel deployment issue:
1. Check your package.json 'engines' field...
2. Make sure NODE_VERSION in .env matches...
[detailed explanation]"

Reactions: 👍 47 | ❤️ 23 | 🔥 12

📌 This message is valuable! What should we do?
[Save to Knowledge Base] [Export to Blog] [Dismiss]
```

João clicks **"Save to Knowledge Base"**

### What Happens:
1. SIGMA creates article: "How to Fix Vercel Deployment Issues (Student Solution)"
2. Article saved to João's internal wiki (or SIGMA hosts it)
3. **RAG Updated:** Now searchable by AI
4. **Metadata added:** Source = Pedro's message, Date = Week 2, Topic = Deployment

---

### Tuesday: New Video Posted

João uploads YouTube video: "Async/Await Explained"

**SIGMA automatically:**
1. Detects new video (RSS feed monitor)
2. Downloads transcript via YouTube API
3. Chunks transcript → Embeddings
4. **RAG Updated:** Video content now searchable
5. Dashboard notification: "✅ New knowledge source indexed: YouTube video (8 minutes)"

---

### Wednesday: Living RAG in Action

Student asks in Telegram:
> "How do I fix the 'Failed to compile' error on Vercel?"

**Before SIGMA:** João types 200-word answer (15 min)

**With SIGMA Ask-DB (RAG Add-on):**
SIGMA bot responds in Telegram:
```
🤖 Based on past discussions:

"To fix Vercel deployment issues, check these steps:
1. Verify your package.json 'engines' field matches...
2. Ensure NODE_VERSION in .env...
[rest of solution]"

📚 Source: Pedro's answer (Week 2, Day 3)
🔗 Read full article: [link]
```

**Time saved:** 15 minutes
**Student:** Got instant answer, problem solved
**João:** Didn't even see the question (SIGMA handled it)

---

## Week 5: Knowledge Base Growing

João's SIGMA dashboard shows:

```
📚 Living Knowledge Base Status

Total Sources: 87
- 45 promoted chat messages (high-reaction answers)
- 12 YouTube videos (transcribed + indexed)
- 18 blog posts (auto-synced from WordPress)
- 12 PDF resources (manually uploaded)

Most Referenced:
1. "Vercel Deployment Guide" (cited 34 times)
2. "Async/Await Deep Dive" (cited 28 times)
3. "React Hooks Cheatsheet" (cited 19 times)

AI Answer Rate: 67%
(67% of questions answered automatically by RAG)
```

---

## Week 8: Sentiment Alert

João gets notification:

```
⚠️ Sentiment Alert

Group sentiment dropped 25% in last 3 days.
Current mood: 😤 Frustrated (40%) | 😐 Neutral (35%) | 😊 Positive (25%)

Top frustration topics:
1. "useState hooks" (mentioned 23 times, negative sentiment)
2. "deployment" (mentioned 18 times, negative sentiment)

📊 Analysis: Students are struggling with React Hooks. Consider:
- Extra tutorial on hooks
- 1-on-1 office hours
- Polls to gauge understanding
```

**João's action:**
1. Checks recent messages (SIGMA highlights key frustration moments)
2. Posts poll: "Are React Hooks confusing? Do you want an extra session?"
3. Result: 80% vote yes
4. Schedules extra tutorial → Sentiment recovers by Week 9

**Impact:** Caught problem early (Week 8 vs Week 12 when students drop out)

---

## Week 12: Results

### Before SIGMA (Previous Cohorts):
- ⏱️ 8 hours/week answering questions = **96 hours total**
- 😞 3-5 student dropouts per cohort
- 📚 0 reusable knowledge captured
- 🔄 Next cohort: Start from scratch

### After SIGMA (This Cohort):
- ⏱️ 2 hours/week answering questions = **24 hours total**
- ✅ **72 hours saved** (72% reduction)
- 😊 Only 1 dropout (caught struggling students early via sentiment)
- 📚 87 knowledge sources captured and growing
- 🤖 67% of questions auto-answered
- 🔄 Next cohort: Knowledge base already built

### ROI:
- **Time saved:** 72 hours = $3,600 value (at $50/hr)
- **Revenue saved:** 2 fewer dropouts = $6,000 (at $3k per student)
- **SIGMA cost:** $39/month × 3 months = $117
- **ROI:** 82x return on investment

---

## Technical Flow (How It Works)

### Reaction-Based Promotion

```mermaid
sequenceDiagram
    participant Student
    participant Telegram
    participant SIGMA
    participant Dashboard
    participant RAG

    Student->>Telegram: Posts helpful answer
    Telegram->>SIGMA: Message + metadata
    SIGMA->>SIGMA: Track reactions (👍❤️🔥)

    Note over SIGMA: Threshold reached (20+ reactions)

    SIGMA->>Dashboard: "Promote this content?"
    Dashboard->>João: Notification
    João->>Dashboard: Click "Save to KB"
    Dashboard->>SIGMA: Approve promotion
    SIGMA->>RAG: Create article + index
    RAG-->>SIGMA: ✅ Indexed
    SIGMA->>Dashboard: Update KB count
```

---

### Auto-Sync External Content

```mermaid
sequenceDiagram
    participant João
    participant YouTube
    participant SIGMA
    participant RAG

    João->>YouTube: Upload tutorial video
    YouTube->>SIGMA: RSS feed update detected
    SIGMA->>YouTube: Fetch transcript via API
    SIGMA->>SIGMA: Clean + chunk transcript
    SIGMA->>RAG: Create embeddings + index
    RAG-->>SIGMA: ✅ Indexed
    SIGMA->>Dashboard: "New source added: [video title]"
```

---

### AI Q&A (Ask-DB)

```mermaid
sequenceDiagram
    participant Student
    participant Telegram
    participant SIGMA
    participant RAG
    participant OpenAI

    Student->>Telegram: "How do I deploy to Vercel?"
    Telegram->>SIGMA: Message received
    SIGMA->>RAG: Search relevant sources
    RAG-->>SIGMA: Top 3 matches (scores)
    SIGMA->>OpenAI: Generate answer with context
    OpenAI-->>SIGMA: Formatted answer
    SIGMA->>Telegram: Post answer with citations
    Telegram-->>Student: "Based on Pedro's answer..."
```

---

## Screenshot Mockups (Wireframes)

### 1. Dashboard - Knowledge Base Overview
```
┌─────────────────────────────────────────────────┐
│ 📚 Living Knowledge Base                        │
├─────────────────────────────────────────────────┤
│                                                 │
│  Total Sources: 87  ●●●●●●●●○○ 87% complete   │
│                                                 │
│  Sources Breakdown:                             │
│  🗨️ Promoted Chats: 45                          │
│  🎥 YouTube Videos: 12                          │
│  📝 Blog Posts: 18                              │
│  📄 PDF Uploads: 12                             │
│                                                 │
│  AI Performance:                                │
│  ✅ Questions Auto-Answered: 67%               │
│  ⏱️ Avg Response Time: 3.2s                    │
│  ⭐ Answer Rating: 4.6/5 (from 89 votes)       │
│                                                 │
│  Most Cited Sources:                            │
│  1. Vercel Deployment Guide (34 citations)     │
│  2. Async/Await Tutorial (28 citations)        │
│  3. React Hooks Cheatsheet (19 citations)      │
│                                                 │
│  [View All Sources] [Connect New Source]       │
└─────────────────────────────────────────────────┘
```

---

### 2. Content Promotion Notification
```
┌─────────────────────────────────────────────────┐
│ 📌 Content Promotion Suggestion                 │
├─────────────────────────────────────────────────┤
│                                                 │
│  💬 Message from @pedro (2 hours ago):         │
│                                                 │
│  "Here's how I solved the Vercel deployment    │
│   issue: 1. Check package.json 'engines'...    │
│   [shows preview of message]"                   │
│                                                 │
│  Reactions: 👍 47  ❤️ 23  🔥 12                 │
│  Quality Score: 9.2/10 (high value)            │
│                                                 │
│  Suggested Actions:                             │
│  • Save to Internal Knowledge Base              │
│  • Export to Blog (WordPress)                   │
│  • Export to Wiki (Notion/Confluence)           │
│  • Host on SIGMA (we'll create article)         │
│                                                 │
│  [Save to KB] [Export Options ▼] [Dismiss]     │
└─────────────────────────────────────────────────┘
```

---

### 3. AI Answer in Telegram (User View)
```
Telegram Group: JavaScript Bootcamp 2025

@newstudent: How do I fix "Failed to compile"
error when deploying to Vercel?

🤖 SIGMA Bot (replied in 3.2s):
Based on past discussions in this group:

**Common Vercel Deployment Fixes:**
1. Check your package.json "engines" field
   matches your Node version
2. Ensure NODE_VERSION in .env file is correct
3. Verify all dependencies in package.json
4. Try `npm ci` instead of `npm install`

📚 Sources:
• Pedro's solution (Week 2) - 47 reactions
• "Deployment Troubleshooting" blog post
• YouTube: "Common Vercel Errors" (8:34)

🔗 Full guide: [link to detailed article]

Was this helpful? 👍 | 👎
```

---

## Feature Usage Breakdown

| Feature | How João Uses It | Impact |
|---------|------------------|--------|
| **Sentiment Analysis** | Tracks cohort mood. Gets alerts when frustration spikes. | Caught React Hooks confusion in Week 8 (vs Week 12 dropout). Saved 2 students. |
| **Living RAG** | Promoted 45 student answers + 12 videos + 18 blogs. AI answers 67% of questions. | Saved 72 hours over 12 weeks. Reduced repeat questions by 67%. |
| **Photo/Video Intelligence** | Students share code screenshots. SIGMA OCRs text, detects error patterns. | Identified "useState syntax errors" trending → Created targeted tutorial. |
| **Multi-Platform** | Telegram (primary) + WhatsApp (announcements) in one dashboard. | Saved 30 min/day switching between apps. |
| **Polls** | Quick understanding checks after each module. | 80% response rate (vs 20% with Google Forms). Instant feedback. |
| **Engagement Analytics** | Sees who's active, who's silent for 3+ days. | Proactive outreach to 8 silent students → 7 re-engaged. |

---

## Next Cohort (Week 1, New Students)

João starts fresh cohort with **87 knowledge sources already loaded**.

**New student asks:** "How do I set up my development environment?"

**SIGMA AI:** Instantly responds with answer from previous cohort (promoted chat + YouTube tutorial)

**João:** Doesn't even see the question.

**New student:** Problem solved in 30 seconds.

**This is the magic:** Knowledge compounds. Each cohort adds more. João's workload goes DOWN while quality goes UP.

---

## Key Takeaways

1. **Living Knowledge Base ≠ Static Wiki**
   - Static wiki: Write once, outdated in 2 months, nobody maintains it
   - Living KB: Grows automatically (promoted chats + auto-synced content), always current

2. **Sentiment = Leading Indicator**
   - Lagging: Student dropout (too late)
   - Leading: Sentiment drop 3 weeks before dropout (can still save them)

3. **Photo/Video Intelligence = Proactive Teaching**
   - Not just "12 images shared" (useless)
   - "8 useState error screenshots" (actionable—create targeted tutorial)

4. **ROI Is Insane**
   - $117 investment → $9,600 value (time + revenue saved)
   - 82x return
   - Compounds every cohort (knowledge base grows)

5. **Zero Friction for Students**
   - They keep using Telegram (no app switching)
   - AI answers appear naturally in chat (not a separate tool)
   - They don't even know SIGMA exists (it just works)

---

← **Back:** [PRD Master](118_PRD_Master)
↑ **Up:** [Home](Home)
→ **Next:** [Scenario: Company Internal Team](120_Scenario_Company_Internal_Team)