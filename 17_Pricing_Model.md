# Pricing Model

> **Status:** Active
> **Owner:** Product Team
> **Last updated:** 2025-09-29
> **Scope:** AS-IS


## Overview

Hybrid base subscription + usage + add-on modules.

## Plan Structure

| Tier | Base Monthly | Included Messages | Included Polls | Add-ons Available | Notes |
|------|--------------|-------------------|----------------|-------------------|-------|
| Core | $X | 1M normalized | 50 active | Guardian, RAG, Broadcasts | Entry |
| Growth | $Y | 5M | 200 | All + Priority Support | Mid-market |
| Enterprise | Custom | 20M | 500 | All + SSO, Audit Export | Contracts |

## Add-On Metrics

| Add-on | Metric Basis | Pricing Basis |
|--------|--------------|---------------|
| Guardian Pro | Flags processed | Per 1k flags |
| Ask‑DB | RAG queries | Per 1k queries (banded) |
| Broadcasts | Delivered messages | Per 1k delivered |

## Gating Flags

`guardian.pro.enabled`, `askdb.enabled`, `broadcasts.enabled`, `youtube.live.enabled`

## Expansion Drivers

* Increased message volume → higher analytics baseline.
* Add-on attach via in-app upsell prompts (contextual usage thresholds).



---
← **Back:** [Strategy & Phasing](16_Strategy_Phasing)
↑ **Up:** [Home](Home)
→ **Next:** [Feature Acceptance Matrix](18_Feature_Acceptance_Matrix)
