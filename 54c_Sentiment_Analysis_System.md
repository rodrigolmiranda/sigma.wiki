# Sentiment Analysis System

> **Status:** Active
> **Owner:** Architecture Team / Data Science
> **Last updated:** 2025-09-30
> **Scope:** AS-IS + TO-BE


## Purpose

**Simple:** How SIGMA understands if your group is happy 😊, frustrated 😤, or neutral 😐.

Sentiment = leading indicator. Catch problems before people quit.

---

## What Is Sentiment Analysis?

**Traditional analytics (lagging indicators):**
- Message count dropped 30% → Someone already left
- User inactive for 2 weeks → Already disengaged
- Churn happened → Too late

**Sentiment analysis (leading indicators):**
- Sentiment dropped from 75% positive → 40% positive → Problem brewing
- Frustration keywords spiking → Intervention needed NOW
- Burnout signals detected → Check in BEFORE resignation

**The magic:** See problems 4-6 weeks earlier. Fix before damage.

---

## How It Works (Technical + Simple)

### Input: Messages from Chat
```
"I love this new feature! 🔥" → Positive
"The deployment keeps failing..." → Negative
"Meeting at 3pm" → Neutral
"This is so frustrating, third time today 😤" → Very Negative
```

### Processing Pipeline:

```mermaid
graph TB
    Message[Chat Message] -->|Text| Preprocess[Preprocessing]
    Message -->|Emoji| Emoji[Emoji Analysis]
    Message -->|Reaction| Reaction[Reaction Analysis]

    Preprocess -->|Clean Text| NLP[NLP Model]
    Emoji -->|Decode| Sentiment[Sentiment Scorer]
    Reaction -->|Weight| Sentiment

    NLP -->|Score -1 to +1| Sentiment
    Sentiment -->|Aggregate| GroupScore[Group Sentiment Score]
    Sentiment -->|Track| Trend[Trend Analysis]

    GroupScore -->|Dashboard| Display
    Trend -->|Alerts| Alerts[Alert Engine]
```

---

## Sentiment Scoring

### Individual Message Score

**Range:** -1.0 (very negative) → 0.0 (neutral) → +1.0 (very positive)

**Components weighted:**
1. **Text NLP (70%):** Language model analyzes words/phrases
2. **Emojis (20%):** 😊=+0.8, 😐=0, 😤=-0.7, 🔥=+0.9
3. **Reactions (10%):** 👍=+0.6, ❤️=+0.8, 👎=-0.8

**Example:**
```
Message: "I'm stuck on this bug 😤"
- Text NLP: -0.4 (keyword: "stuck", "bug")
- Emoji: -0.7 (frustrated face)
- No reactions yet
→ Final score: (0.7 × -0.4) + (0.2 × -0.7) + (0.1 × 0) = -0.42
→ Classification: Negative
```

---

### Group Sentiment (Aggregated)

**Calculation:**
- Last 24 hours: All message scores averaged
- Weighted by engagement (more active users = higher weight)
- Displayed as percentage distribution:
  - 😊 Positive: Messages with score > +0.2
  - 😐 Neutral: Messages with score -0.2 to +0.2
  - 😤 Negative: Messages with score < -0.2

**Dashboard display:**
```
Group Sentiment (Last 24h):
━━━━━━━━━━━━━━━━━━━━━━━━━
😊 Positive:   68% ████████████████░░░░
😐 Neutral:    22% ██████░░░░░░░░░░░░░░
😤 Negative:   10% ███░░░░░░░░░░░░░░░░░

Overall mood: Positive ↑ (+5% vs yesterday)
```

---

## Language Support

### Phase 1 (Current):
- ✅ **English:** Full NLP model
- ✅ **Portuguese (pt-BR):** Brazilian Portuguese (different from EU Portuguese)
  - Slang: "massa", "show", "massa demais" = positive
  - Business: "reunião", "projeto", "deadline" = neutral
  - Frustration: "não aguento", "que saco", "que raiva" = negative

### Phase 2 (Roadmap):
- Spanish (es)
- French (fr)
- German (de)

### Emoji = Universal:
- Works across all languages
- 😊❤️🔥👍 = positive (every language)
- 😤😡👎 = negative (every language)

---

## Use Cases

### 1. Team Burnout Detection (Company)

**Scenario:** Remote startup with 45 employees on Slack + Telegram

**Sentiment tracking:**
```
Week 1: 😊 75% positive
Week 2: 😊 72% positive
Week 3: 😐 58% positive (⚠️ dropping)
Week 4: 😤 42% positive (🚨 ALERT)
```

**Alert triggered:**
```
⚠️ Burnout Risk: Team Sentiment Dropped 33%

Analysis:
• Engineering team: 68% → 35% (highest drop)
• Keywords: "overwhelmed", "too much", "deadline"
• 3 engineers messaging at odd hours (1am-3am)

Recommendation: Check in with engineering lead
```

**Action:** CTO Sarah does 1-on-1s, discovers scope creep on project, adjusts deadlines.

**Result:** Week 5 sentiment rebounds to 65% positive. 0 resignations (vs 2 last quarter).

---

### 2. Student Engagement (Education)

**Scenario:** Bootcamp with 300 students on Telegram

**Cohort sentiment:**
```
Week 3: 😊 82% (honeymoon phase)
Week 5: 😐 68% (reality sets in)
Week 8: 😤 48% (React Hooks module) 🚨
Week 9: 😊 71% (after extra tutorial)
```

**Week 8 alert:**
```
🚨 Learning Struggle Detected

Topic causing frustration: "React Hooks"
Negative keywords:
• "confused" (mentioned 34 times)
• "don't understand useState" (mentioned 18 times)
• "too complicated" (mentioned 12 times)

Suggested action: Extra Q&A session or tutorial
```

**Action:** João schedules bonus React Hooks workshop.

**Result:** Sentiment recovers. 1 dropout (vs avg 3-5 without intervention).

---

### 3. Product Community Feedback (SaaS)

**Scenario:** Discord community (5,000 users) after new pricing launch

**Sentiment before/after:**
```
Before Pricing Change: 😊 78% positive
Day 1 After Launch: 😤 32% positive 🚨
Day 2: 😤 28% positive (getting worse)
Day 3: 😊 55% positive (after CEO response)
```

**Alert Day 1:**
```
🚨 CRITICAL: Community Sentiment Crashed 46%

Topic: "new pricing"
Negative sentiment: 68% of pricing mentions
Keywords: "expensive", "unfair", "can't afford", "switching"

Top complaint: "No grandfathered pricing for existing users"

Urgent action needed: Address pricing concerns publicly
```

**Action:** CEO posts explanation + grandfather clause for existing users.

**Result:** Sentiment recovers within 48 hours. Churn avoided.

---

## Sentiment by Topic (Advanced)

**Not just overall mood—track sentiment PER TOPIC.**

**Example (SaaS product community):**
```
Topic Sentiment Breakdown:

"new feature X": 😊 85% positive
• "Love the new export feature!"
• "This saves me hours!"

"pricing": 😤 32% positive
• "Too expensive"
• "Can't justify the cost"

"support response time": 😐 58% neutral
• "Support is okay, could be faster"

"mobile app": 😤 45% positive
• "Crashes on iOS 18"
• "Waiting for Android update"
```

**Action:** Fix pricing perception + prioritize mobile app bugs.

---

## Alerts & Thresholds

### Automatic Alerts

| Alert Type | Trigger | Severity | Example |
|------------|---------|----------|---------|
| **Sentiment Drop** | >20% decrease in 7 days | MEDIUM | Team mood 75% → 55% |
| **Sentiment Crash** | >40% decrease in 7 days | HIGH | Community 78% → 38% (pricing backlash) |
| **Individual Burnout** | User's sentiment <30% for 3+ days | MEDIUM | Engineer showing frustration signals |
| **Topic Negativity** | Topic <40% positive, >50 mentions | MEDIUM | "Bug X" trending negatively |
| **Sustained Low** | Group <50% positive for 14+ days | HIGH | Long-term morale issue |

---

## Privacy & Ethics

### What We Track:
- ✅ Aggregate sentiment (group level)
- ✅ Individual sentiment trends (for burnout detection)
- ✅ Topic-based sentiment

### What We DON'T Do:
- ❌ Surface specific negative messages to bosses (no surveillance)
- ❌ Flag individual users without context (no witch hunts)
- ❌ Track off-platform behavior
- ❌ Sell sentiment data

### Ethical Guidelines:
1. **Alerts, not surveillance:** SIGMA alerts leaders to group-level problems, not individual "complainers"
2. **Context required:** Individual burnout alerts suggest "check in," not "punish"
3. **Opt-out available:** Users can request exclusion from sentiment tracking
4. **Transparency:** Users know sentiment analysis happens (disclosed in bot intro message)

---

## Technical Implementation

### NLP Model Stack

**Current (Phase 1):**
- OpenAI GPT-4 API (sentiment classification)
- Prompt engineering for pt-BR + en
- Emoji dictionary (250+ emojis mapped)

**Phase 2 (Roadmap):**
- Fine-tuned model on chat data (faster, cheaper)
- Self-hosted option (privacy-sensitive customers)

### API Call Example:

```json
// Request to OpenAI
{
  "model": "gpt-4",
  "messages": [
    {
      "role": "system",
      "content": "You are a sentiment analyzer. Score messages from -1 (very negative) to +1 (very positive). Consider context, sarcasm, and cultural nuances. Language: pt-BR."
    },
    {
      "role": "user",
      "content": "Analyze sentiment:\n\n'Estou preso nesse bug há 3 horas, que raiva 😤'\n\nReturn JSON: {score: float, reasoning: string}"
    }
  ]
}

// Response
{
  "score": -0.65,
  "reasoning": "Strong negative. Keywords: 'preso' (stuck), 'raiva' (anger). Frustrated emoji reinforces negativity."
}
```

**Cost:** ~$0.002 per message analyzed (Phase 1). Target <$0.0005 with fine-tuned model (Phase 2).

---

## Integration with Other Modules

### 1. Living RAG (Ask-DB)
**Connection:** Sentiment affects promotion scoring
- High-reaction + positive sentiment = promote to knowledge base
- High-reaction + negative sentiment = flag for review (might be complaint, not solution)

### 2. Guardian (Moderation)
**Connection:** Sentiment flags toxic content
- Very negative + personal attack keywords = moderation flag
- Sustained negative from one user = potential harassment

### 3. Engagement Analytics
**Connection:** Sentiment explains engagement drops
- High messages + negative sentiment = problem discussion (not good engagement)
- Low messages + positive sentiment = healthy quiet period

### 4. Polls
**Connection:** Sentiment predicts poll responses
- Ask for feedback when sentiment is high (better participation)
- Avoid polls during sentiment crashes (biased responses)

---

## Dashboards & Visualizations

### Group Sentiment Timeline
```
Group Mood Over Time (Last 30 Days)

Sentiment %
100% ┤
 90% ┤     ╭───╮
 80% ┤    ╱     ╰╮
 70% ┤  ╱        ╰╮     ╭─
 60% ┤ ╱          ╰╮   ╱
 50% ┤╱            ╰─╮╱
 40% ┤              ╰
     └──────────────────────────────
     1    5    10   15   20   25  30
            Days

Notable Events:
▼ Day 14: Pricing announcement (sentiment dropped 35%)
▲ Day 18: CEO response (sentiment recovered)
▼ Day 22: Bug reports spike (sentiment dip)
```

---

### Individual Sentiment (Privacy-Protected View)
```
Team Member Risk Assessment

High Risk (Check-In Needed):
• Member A: 😤 28% positive (down from 72% 2 weeks ago)
• Member B: 😤 35% positive (consistent low for 10 days)

Medium Risk (Monitor):
• Member C: 😐 52% positive (stable but below average)

Healthy:
• 42 members: 😊 65-85% positive (no action needed)
```

**Important:** No message content shown. Just sentiment trend + "check-in recommended."

---

## Success Metrics

| Metric | Target | Measurement |
|--------|--------|-------------|
| Alert Accuracy | 80%+ alerts lead to confirmed issues | Survey after each alert |
| Early Detection | 4-6 weeks before churn/resignation | Compare alert date vs event date |
| Sentiment Coverage | 90%+ messages analyzed | Technical metric |
| False Positive Rate | <15% | Dismissed alerts / total alerts |
| Language Accuracy | 85%+ (pt-BR), 90%+ (en) | Manual review sample |

---

## Roadmap

### Phase 2 (Q2 2025):
- ✅ Sentiment by channel/sub-group (e.g., Engineering vs Sales sentiment)
- ✅ Celebration detection ("🎉 Team just shipped!" = morale boost moments)
- ✅ Controversy detection (polarized sentiment = potential conflict)

### Phase 3 (Q3 2025):
- ✅ Voice message sentiment (tone analysis)
- ✅ Video sentiment (facial expression + speech analysis)
- ✅ Predictive alerts ("Team on track for burnout in 3 weeks")

---

## Key Takeaways

1. **Sentiment = Leading Indicator**
   - Traditional metrics: Tell you AFTER the problem
   - Sentiment: Warns you BEFORE the problem

2. **Catch Problems Early**
   - Burnout signals 4-6 weeks before resignation
   - Student struggle 2-3 weeks before dropout
   - Community backlash hours after controversial decision

3. **Topic-Level Insights**
   - Not just "team is unhappy" (useless)
   - "Team frustrated about deployment process" (actionable)

4. **Privacy-First Design**
   - No surveillance (aggregate trends, not individual spying)
   - Opt-out available
   - Context required (never punish based on sentiment alone)

5. **Multi-Language Support**
   - pt-BR = critical for Brazil
   - Emoji = universal (works everywhere)

6. **ROI Is Massive**
   - Prevent 1 employee resignation = $50k saved
   - Prevent 3 student dropouts = $9k revenue saved
   - Catch community backlash early = priceless (brand reputation)

---

← **Back:** [Analytics Events Mapping](54_Analytics_Events_Mapping)
↑ **Up:** [Home](Home)
→ **Next:** [KPI Metric Mapping](55_KPI_Metric_Mapping)