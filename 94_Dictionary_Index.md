# 94_Dictionary_Index

> **Status:** Draft
> **Owner:** Engineering / Product
> **Last updated:** 2025-09-29
> **Scope:** AS-IS

## Purpose

Central registry for internationalization (i18n) keys, mapping UI elements, actions, errors, and pages to translatable text resources.

## Key Pattern

Format: `TXT:<ObjectID>:<field>`

- **ObjectID:** The ID of the object (UI:*, ACT:*, PG:*, ERR:*)
- **field:** The specific text field (title, label, description, tooltip, placeholder, message)

## Supported Locales

| Locale | Language | Status | Coverage |
|--------|----------|--------|----------|
| en | English (Default) | Active | 100% |
| es | Spanish | Planned | 0% |
| pt | Portuguese (Brazil) | Planned | 0% |
| fr | French | Future | 0% |

## Key Registry

### Page Titles

| Key | Object | English | Notes |
|-----|--------|---------|-------|
| TXT:PG:GA:01.1.title | Tenants List | "Tenant Management" | Page header |
| TXT:PG:GA:01.2.title | Tenant Detail | "Tenant Details" | Page header |
| TXT:PG:GA:02.1.title | Plans Catalog | "Subscription Plans" | Page header |
| TXT:PG:TW:01.1.title | Dashboard | "Dashboard" | Page header |
| TXT:PG:TW:02.1.title | Polls List | "Polls" | Page header |
| TXT:PG:TW:02.2.title | Poll Create | "Create New Poll" | Page header |

### UI Elements

| Key | Object | English | Notes |
|-----|--------|---------|-------|
| TXT:UI:GA:01.1:01.header | Tenants Table | "Active Tenants" | Table caption |
| TXT:UI:GA:01.1:02.placeholder | Filter Bar | "Search tenants..." | Input placeholder |
| TXT:UI:GA:01.1:03.tooltip | Risk Badge | "Churn risk score based on activity" | Hover tooltip |
| TXT:UI:TW:02.2:01.label | Question Input | "Poll Question" | Field label |
| TXT:UI:TW:02.2:01.placeholder | Question Input | "What would you like to ask?" | Field placeholder |
| TXT:UI:TW:02.2:02.label | Options List | "Answer Options" | Field label |
| TXT:UI:TW:02.2:04.label | Submit Button | "Create Poll" | Button text |

### Actions

| Key | Object | English | Notes |
|-----|--------|---------|-------|
| TXT:ACT:GA:01.1:01.label | Create Tenant | "New Tenant" | Button label |
| TXT:ACT:GA:01.1:01.confirm | Create Tenant | "Create new tenant account?" | Confirmation dialog |
| TXT:ACT:GA:01.1:03.label | Suspend Tenant | "Suspend" | Menu item |
| TXT:ACT:GA:01.1:03.confirm | Suspend Tenant | "Suspend this tenant? Users will lose access." | Warning |
| TXT:ACT:TW:02.1:01.label | Create Poll | "New Poll" | Button label |
| TXT:ACT:TW:02.1:02.label | Close Poll | "Close Poll" | Action label |
| TXT:ACT:TW:02.1:02.confirm | Close Poll | "Close this poll? No more votes will be accepted." | Confirmation |

### Error Messages

See [Error Catalogue](73_Error_Catalogue) for complete error message keys following pattern `TXT:ERR:<AREA>:<CODE>.message`

### Common Terms

| Key | English | Context |
|-----|---------|---------|
| TXT:common.save | "Save" | Generic save action |
| TXT:common.cancel | "Cancel" | Generic cancel action |
| TXT:common.delete | "Delete" | Generic delete action |
| TXT:common.edit | "Edit" | Generic edit action |
| TXT:common.loading | "Loading..." | Loading state |
| TXT:common.error | "An error occurred" | Generic error |
| TXT:common.success | "Success" | Generic success |
| TXT:common.confirm | "Confirm" | Generic confirmation |
| TXT:common.yes | "Yes" | Affirmative |
| TXT:common.no | "No" | Negative |

### Validation Messages

| Key | English | Context |
|-----|---------|---------|
| TXT:validation.required | "This field is required" | Empty required field |
| TXT:validation.email | "Please enter a valid email address" | Invalid email format |
| TXT:validation.min_length | "Minimum {min} characters required" | Too short |
| TXT:validation.max_length | "Maximum {max} characters allowed" | Too long |
| TXT:validation.unique | "This value already exists" | Duplicate value |

## Locale File Structure

```
/locales/
  /en/
    common.json
    pages.json
    actions.json
    errors.json
    validation.json
  /es/
    common.json
    pages.json
    actions.json
    errors.json
    validation.json
```

## Implementation Guidelines

1. **Key Creation:** New UI elements and actions MUST have i18n keys added before deployment
2. **Fallback:** Always fallback to English if translation missing
3. **Placeholders:** Use named placeholders like `{name}`, not positional `{0}`
4. **Pluralization:** Use ICU message format for plurals
5. **Date/Time:** Use locale-specific formatting
6. **Numbers/Currency:** Use locale-specific formatting

## Testing Requirements

- All keys must have English values (100% coverage)
- Keys must be tested for:
  - Text overflow in UI
  - Character encoding
  - Placeholder substitution
  - Pluralization rules

## Maintenance Process

1. **Adding Keys:**
   - Add to this index first
   - Add English value to locale file
   - Create JIRA ticket for translations

2. **Deprecating Keys:**
   - Mark as deprecated in this index
   - Keep in locale files for 2 releases
   - Remove after migration complete

## Cross-References

- [Portal Sitemaps](97_Portal_GA_Sitemap) — UI and Action definitions
- [Error Catalogue](73_Error_Catalogue) — Error message keys
- [RBAC Access Model](93_RBAC_Access_Model) — Permission labels
- [Naming Conventions](96_Naming_Conventions) — Key naming patterns


---
← **Back:** [93_RBAC_Access_Model](93_RBAC_Access_Model)
↑ **Up:** [Home](Home)
→ **Next:** [ID Reference Matrix](95_ID_Reference_Matrix)
