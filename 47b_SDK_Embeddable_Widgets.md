# SDK: Embeddable Widgets

> **Status:** Draft
> **Owner:** Engineering Team
> **Last updated:** 2025-09-30
> **Scope:** AS-IS

## Purpose

**Simple:** JavaScript SDK that lets owners embed SIGMA analytics widgets into their own websites, portals, or LMS platforms.

**Use cases:**
- Course creators show engagement stats on student dashboard
- Community owners display rankings on member portal
- Corporate teams embed metrics in intranet
- Agencies white-label analytics for clients

**Phase:** 2 (not MVP, but high value addon)

---

## Architecture Overview

```mermaid
graph TB
    subgraph "Owner's Website"
        HTML[HTML Page]
        SDK[SIGMA SDK JS]
        WIDGET[Widget Container]
    end

    subgraph "SIGMA Platform"
        API[Public Stats API]
        AUTH[API Key Service]
        CACHE[Redis Cache]
        DB[(PostgreSQL)]
    end

    HTML -->|Loads| SDK
    SDK -->|Init with API key| AUTH
    AUTH -->|Validate| API
    SDK -->|Fetch widget data| API
    API -->|Check cache| CACHE
    CACHE -->|Miss| DB
    DB -->|Stats data| API
    API -->|JSON response| SDK
    SDK -->|Render| WIDGET
```

---

## Quick Start

### Installation

**Via CDN (easiest):**
```html
<script src="https://cdn.sigma.ai/sdk/v1.js"></script>
```

**Via NPM:**
```bash
npm install @sigma-ai/widgets
```

### Basic Usage

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Community Dashboard</title>
    <script src="https://cdn.sigma.ai/sdk/v1.js"></script>
</head>
<body>
    <!-- Engagement overview widget -->
    <div id="sigma-engagement"></div>

    <script>
        // Initialize SDK
        SigmaSDK.init({
            apiKey: 'sk_live_abc123...',
            theme: 'light'
        });

        // Render engagement widget
        SigmaSDK.render('engagement', {
            container: '#sigma-engagement',
            period: '7d',
            showComparison: true
        });
    </script>
</body>
</html>
```

**Result:** Widget shows engagement metrics with week-over-week comparison.

---

## Available Widgets

### 1. Engagement Overview

**Widget ID:** `engagement`

**What it shows:**
- Total messages (with % change)
- Active members (with trend)
- Sentiment score
- Engagement rate

**Example:**
```javascript
SigmaSDK.render('engagement', {
    container: '#engagement-widget',
    period: '7d',           // 7d, 30d, 90d
    showComparison: true,   // Show vs previous period
    theme: 'dark'           // light, dark, auto
});
```

**Visual:**
```
┌─────────────────────────────────────────┐
│ Engagement Overview (Last 7 days)       │
├─────────────────────────────────────────┤
│                                          │
│  1,247 messages        156 active       │
│  ↗️ +15%               ↗️ +8%            │
│                                          │
│  😊 Sentiment: 0.72    🔥 Engagement: 85%│
│                                          │
└─────────────────────────────────────────┘
```

### 2. Top Contributors Leaderboard

**Widget ID:** `leaderboard`

**What it shows:**
- Top 5-10 contributors
- Messages count
- Engagement score
- Rank badges

**Example:**
```javascript
SigmaSDK.render('leaderboard', {
    container: '#leaderboard',
    limit: 5,               // Show top N
    period: '30d',
    showAvatars: true,
    showScores: true
});
```

**Visual:**
```
┌─────────────────────────────────────────┐
│ Top Contributors (Last 30 days)         │
├─────────────────────────────────────────┤
│                                          │
│ 🥇 Maria Silva         98 score         │
│    127 messages                          │
│                                          │
│ 🥈 Pedro Costa         87 score         │
│    98 messages                           │
│                                          │
│ 🥉 Ana Santos          81 score         │
│    76 messages                           │
│                                          │
└─────────────────────────────────────────┘
```

### 3. Activity Timeline

**Widget ID:** `timeline`

**What it shows:**
- Messages over time (line chart)
- Sentiment trends
- Event markers (polls, broadcasts)

**Example:**
```javascript
SigmaSDK.render('timeline', {
    container: '#timeline',
    period: '30d',
    metric: 'messages',     // messages, sentiment, engagement
    showEvents: true        // Mark polls, broadcasts
});
```

### 4. Sentiment Gauge

**Widget ID:** `sentiment`

**What it shows:**
- Current sentiment score (-1 to +1)
- Visual gauge
- Trend arrow

**Example:**
```javascript
SigmaSDK.render('sentiment', {
    container: '#sentiment',
    showTrend: true,
    thresholds: {           // Custom ranges
        negative: -0.3,
        neutral: 0.3,
        positive: 1.0
    }
});
```

### 5. Custom Metric Card

**Widget ID:** `metric`

**What it shows:**
- Single metric value
- Comparison vs previous period
- Custom label

**Example:**
```javascript
SigmaSDK.render('metric', {
    container: '#poll-participation',
    metric: 'poll_participation_rate',
    label: 'Poll Participation',
    format: 'percentage',   // number, percentage, duration
    showComparison: true
});
```

---

## Authentication & Security

### API Keys

**Generate in portal:**
1. Go to Settings → API Keys
2. Click "Create API Key"
3. Name: "My Website Widget"
4. Scope: "Public stats (read-only)"
5. Copy key: `sk_live_abc123...`

**Key types:**
| Type | Format | Use Case | Revocable? |
|------|--------|----------|------------|
| **Live** | `sk_live_...` | Production websites | Yes |
| **Test** | `sk_test_...` | Development/staging | Yes |
| **Restricted** | `sk_rest_...` | Specific widgets only | Yes |

**Security best practices:**
- ✅ API keys are read-only (cannot modify data)
- ✅ Rate limited (1000 req/hour per key)
- ✅ CORS-enabled (configure allowed domains in portal)
- ✅ Keys can be revoked instantly
- ❌ DO NOT expose secret keys (use public keys only)

### CORS Configuration

**In portal:**
```
Settings → API Keys → Your Key → Allowed Domains
```

**Add domains:**
```
https://mywebsite.com
https://members.mywebsite.com
https://learn.mycourse.com
```

**Wildcard subdomains:**
```
https://*.mywebsite.com
```

---

## Configuration Options

### Global Config (SDK Init)

```javascript
SigmaSDK.init({
    apiKey: 'sk_live_abc123...',

    // Theme
    theme: 'light',              // light, dark, auto

    // Custom colors (optional)
    colors: {
        primary: '#4F46E5',
        background: '#FFFFFF',
        text: '#111827',
        positive: '#10B981',
        negative: '#EF4444'
    },

    // Locale
    locale: 'en-US',             // en-US, pt-BR, es-ES

    // Performance
    cache: true,                 // Client-side caching
    cacheDuration: 300000,       // 5 minutes

    // Error handling
    onError: (error) => {
        console.error('SIGMA SDK:', error);
    },

    // Loading state
    showLoader: true
});
```

### Per-Widget Config

```javascript
SigmaSDK.render('engagement', {
    container: '#widget',        // CSS selector or DOM element

    // Data
    period: '7d',                // 1d, 7d, 30d, 90d, custom
    customPeriod: {
        start: '2025-09-01',
        end: '2025-09-30'
    },

    // Display
    showComparison: true,
    showTrend: true,
    animated: true,              // Animate on load

    // Customization
    title: 'Community Stats',    // Override default title
    hideHeader: false,
    compact: false,              // Smaller version

    // Interaction
    clickable: true,             // Allow clicking for details
    onClick: (data) => {
        console.log('Widget clicked:', data);
    },

    // Refresh
    autoRefresh: 300000,         // Refresh every 5 min (optional)

    // Theme override (per widget)
    theme: 'dark'
});
```

---

## Advanced Usage

### Multiple Widgets

```javascript
// Initialize once
SigmaSDK.init({ apiKey: 'sk_live_...' });

// Render multiple widgets
SigmaSDK.render('engagement', { container: '#engagement' });
SigmaSDK.render('leaderboard', { container: '#leaderboard' });
SigmaSDK.render('timeline', { container: '#timeline' });
```

### Dynamic Updates

```javascript
// Store widget instance
const widget = SigmaSDK.render('engagement', {
    container: '#engagement',
    period: '7d'
});

// Update period dynamically
document.getElementById('period-selector').addEventListener('change', (e) => {
    widget.update({ period: e.target.value });
});

// Refresh data
widget.refresh();

// Destroy widget
widget.destroy();
```

### Custom Styling

```html
<style>
    /* Override default styles */
    .sigma-widget {
        border-radius: 12px;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    }

    .sigma-widget-header {
        background: linear-gradient(to right, #667eea, #764ba2);
        color: white;
    }

    .sigma-metric-value {
        font-family: 'Inter', sans-serif;
        font-weight: 700;
    }
</style>
```

### React Integration

```jsx
import { useEffect, useRef } from 'react';

function EngagementWidget({ apiKey, period }) {
    const containerRef = useRef(null);
    const widgetRef = useRef(null);

    useEffect(() => {
        // Initialize SDK
        if (!window.SigmaSDK.initialized) {
            window.SigmaSDK.init({ apiKey });
        }

        // Render widget
        widgetRef.current = window.SigmaSDK.render('engagement', {
            container: containerRef.current,
            period
        });

        // Cleanup
        return () => {
            widgetRef.current?.destroy();
        };
    }, [apiKey]);

    // Update when period changes
    useEffect(() => {
        widgetRef.current?.update({ period });
    }, [period]);

    return <div ref={containerRef} />;
}
```

### Vue Integration

```vue
<template>
    <div ref="widgetContainer"></div>
</template>

<script>
export default {
    props: ['apiKey', 'period'],
    mounted() {
        SigmaSDK.init({ apiKey: this.apiKey });
        this.widget = SigmaSDK.render('engagement', {
            container: this.$refs.widgetContainer,
            period: this.period
        });
    },
    watch: {
        period(newPeriod) {
            this.widget.update({ period: newPeriod });
        }
    },
    beforeUnmount() {
        this.widget?.destroy();
    }
}
</script>
```

---

## API Reference

### Public Stats Endpoints

All endpoints require `Authorization: Bearer {apiKey}` header.

#### GET /api/public/stats/:tenantId/engagement

**Response:**
```json
{
    "period": {
        "start": "2025-09-23T00:00:00Z",
        "end": "2025-09-30T00:00:00Z"
    },
    "metrics": {
        "messages": {
            "current": 1247,
            "previous": 1084,
            "change": 15.04
        },
        "activeMembers": {
            "current": 156,
            "previous": 144,
            "change": 8.33
        },
        "sentiment": {
            "current": 0.72,
            "previous": 0.68,
            "change": 5.88
        },
        "engagementRate": {
            "current": 0.85,
            "previous": 0.79,
            "change": 7.59
        }
    }
}
```

#### GET /api/public/stats/:tenantId/leaderboard

**Query params:**
- `period`: 7d, 30d, 90d
- `limit`: 1-100 (default: 10)
- `sort`: messages, reactions, engagement (default: engagement)

**Response:**
```json
{
    "period": "30d",
    "contributors": [
        {
            "rank": 1,
            "userHash": "abc123...",
            "displayName": "Maria Silva",
            "avatar": "https://...",
            "metrics": {
                "messages": 127,
                "reactionsReceived": 234,
                "engagementScore": 98
            },
            "trend": {
                "rankChange": 12,
                "direction": "up"
            }
        }
    ]
}
```

#### GET /api/public/stats/:tenantId/timeline

**Query params:**
- `period`: 7d, 30d, 90d
- `metric`: messages, sentiment, engagement
- `granularity`: hour, day, week

**Response:**
```json
{
    "metric": "messages",
    "granularity": "day",
    "dataPoints": [
        {
            "timestamp": "2025-09-23T00:00:00Z",
            "value": 178
        },
        {
            "timestamp": "2025-09-24T00:00:00Z",
            "value": 203
        }
    ]
}
```

### Rate Limits

| Tier | Requests/Hour | Burst | Overage |
|------|---------------|-------|---------|
| **Free** | 100 | 10 | Block |
| **Paid (base)** | 1,000 | 50 | Block |
| **Embeddable SDK Addon** | 10,000 | 200 | Throttle |
| **Enterprise** | 100,000 | 1,000 | Custom |

**Rate limit headers:**
```
X-RateLimit-Limit: 1000
X-RateLimit-Remaining: 847
X-RateLimit-Reset: 1704067200
```

---

## Error Handling

### Error Codes

| Code | Message | Cause | Solution |
|------|---------|-------|----------|
| `SIGMA_AUTH_INVALID` | Invalid API key | Key wrong or revoked | Check key in portal |
| `SIGMA_AUTH_EXPIRED` | API key expired | Key expired | Generate new key |
| `SIGMA_RATE_LIMIT` | Rate limit exceeded | Too many requests | Upgrade tier or wait |
| `SIGMA_CORS_BLOCKED` | CORS origin not allowed | Domain not whitelisted | Add domain in portal |
| `SIGMA_TENANT_NOT_FOUND` | Tenant not found | Wrong tenant ID | Check configuration |
| `SIGMA_ADDON_REQUIRED` | Embeddable SDK addon required | Feature not enabled | Upgrade to SDK addon |

### Error Handling Example

```javascript
SigmaSDK.init({
    apiKey: 'sk_live_...',
    onError: (error) => {
        switch (error.code) {
            case 'SIGMA_RATE_LIMIT':
                // Show friendly message
                showNotification('Stats are loading slowly. Please wait...');
                break;
            case 'SIGMA_ADDON_REQUIRED':
                // Show upgrade prompt
                showUpgradeModal('Embeddable widgets require SDK addon ($20/mo)');
                break;
            case 'SIGMA_AUTH_INVALID':
                // Log to admin
                reportToAdmin('Invalid SIGMA API key - check configuration');
                break;
            default:
                // Generic fallback
                console.error('SIGMA SDK error:', error);
        }
    }
});
```

---

## Use Case Examples

### Example 1: Course Creator Dashboard

**Scenario:** Bootcamp instructor embeds engagement stats on student dashboard.

**Implementation:**
```html
<!-- Student Dashboard -->
<div class="dashboard">
    <h1>Welcome, João!</h1>

    <div class="stats-grid">
        <!-- Your progress -->
        <div class="card">
            <h3>Your Progress</h3>
            <p>Module 5 of 12 complete</p>
        </div>

        <!-- Community engagement (SIGMA widget) -->
        <div class="card">
            <div id="community-engagement"></div>
        </div>

        <!-- Leaderboard (SIGMA widget) -->
        <div class="card">
            <div id="community-leaderboard"></div>
        </div>
    </div>
</div>

<script>
SigmaSDK.init({
    apiKey: 'sk_live_bootcamp_xyz',
    theme: 'auto'
});

SigmaSDK.render('engagement', {
    container: '#community-engagement',
    period: '7d',
    title: 'Community This Week'
});

SigmaSDK.render('leaderboard', {
    container: '#community-leaderboard',
    limit: 5,
    period: '7d'
});
</script>
```

**Result:** Students see community stats alongside their course progress.

### Example 2: Agency White-label

**Scenario:** Agency manages multiple client communities, embeds stats in client portals.

**Implementation:**
```javascript
// Different API key per client
const clientConfigs = {
    'client-a': { apiKey: 'sk_live_clienta_...', theme: 'light' },
    'client-b': { apiKey: 'sk_live_clientb_...', theme: 'dark' }
};

const currentClient = 'client-a';
const config = clientConfigs[currentClient];

SigmaSDK.init({
    apiKey: config.apiKey,
    theme: config.theme,
    colors: {
        primary: config.brandColor  // Client's brand color
    }
});

// Render widgets
SigmaSDK.render('engagement', { container: '#stats' });
```

**Result:** Each client sees their own stats in their brand theme.

### Example 3: LMS Integration (Future: LNHub)

**Scenario:** LNHub LMS shows SIGMA chat engagement next to course completion.

**Implementation:**
```javascript
// LNHub dashboard
class CourseAnalytics {
    constructor(courseId) {
        this.courseId = courseId;
        this.initSigmaWidgets();
    }

    initSigmaWidgets() {
        SigmaSDK.init({ apiKey: LNHUB_SIGMA_KEY });

        // Engagement widget
        this.engagementWidget = SigmaSDK.render('engagement', {
            container: '#chat-engagement',
            period: '30d'
        });

        // Fetch completion data from LNHub
        this.fetchCompletionData().then(data => {
            this.renderCombinedView(data);
        });
    }

    renderCombinedView(completionData) {
        // Show: "85% course completion + 92% chat engagement = highly engaged cohort"
        const combined = {
            completion: completionData.completionRate,
            engagement: this.engagementWidget.getData().engagementRate
        };

        document.getElementById('combined-score').innerHTML =
            `${combined.completion * 100}% course completion + ` +
            `${combined.engagement * 100}% chat engagement = ` +
            `<strong>Highly engaged cohort!</strong>`;
    }
}
```

---

## Pricing & Addon

**Embeddable SDK Addon:** $20/mo

**What's included:**
- ✅ JavaScript SDK access
- ✅ All widget types
- ✅ 10,000 API requests/hour
- ✅ Custom theming
- ✅ CORS domain whitelisting
- ✅ Priority support

**Bundle with White-label:** $30/mo (save $10)

**Enterprise:**
- Custom request limits
- Dedicated support
- SLA guarantees
- Custom widgets

---

## Performance

### Bundle Size

| Component | Size (gzipped) |
|-----------|----------------|
| SDK core | 12 KB |
| All widgets | 45 KB |
| Total | ~57 KB |

**Optimization:**
- Tree-shaking supported (import only widgets you use)
- Lazy loading widgets
- Cached API responses (5 min default)

### Loading Performance

| Metric | Target | Actual |
|--------|--------|--------|
| First Paint | < 100ms | 78ms |
| Widget Render | < 500ms | 320ms |
| API Response | < 300ms | 215ms |

---

## Testing

### Test Mode

```javascript
SigmaSDK.init({
    apiKey: 'sk_test_...',      // Test key
    testMode: true,             // Mock data
    testData: {
        engagement: {
            messages: { current: 1247, previous: 1084 },
            activeMembers: { current: 156, previous: 144 }
        }
    }
});
```

### Sandbox Environment

Live playground: https://sdk.sigma.ai/playground

- Try all widgets
- Customize themes
- Generate code snippets
- Test API responses

---

## Cross-References

- **Pricing:** [Pricing Model](17_Pricing_Model) — SDK addon details
- **API:** [API Schema Evolution](45_API_Schema_Evolution) — Public API versioning
- **Integration:** [Integrations Catalogue](62_Integrations_Catalogue) — SDK as integration type
- **Future:** [LNHub Integration](99_Future_State/127_Integration_LNHub_LMS) — LMS use case
- **Security:** [Security Controls](71_Security_Controls_and_Standards) — API key security

---

← **Back:** [Component Library](47_Component_Library)
↑ **Up:** [Home](Home)
→ **Next:** [UX Patterns](47a_UX_Patterns)