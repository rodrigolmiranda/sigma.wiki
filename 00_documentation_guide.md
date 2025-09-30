---

# 

**GitHub Wiki (no subfolders) — AS-IS System Guide + Portal Sitemap Standard**

> **Scope:** This guide defines the structure, naming, IDs, linking, traceability, RBAC/i18n wiring, ops standards, and review gates for documenting the **current (AS-IS)** system in a GitHub Wiki **without subfolders**.
> **Rule:** `Home.md` is the landing page (no number). All other pages use **numeric prefixes** for ordering.
> **IDs:** **Globally unique** across the platform (see §4).
> **Tests:** Every **Action (`ACT:`)** and **key Workflow (`WF:`)** must have **at least one `TEST:` ID** (see §9, §11).

---

## 1) Information Architecture (no subfolders)

**Required filenames (suggested order):**

* `Home.md` *(landing page — unnumbered)*
* `00_documentation_guide.md` *(this file)*
* `10_Business_Overview.md`
* `20_Capabilities_and_Personas.md`
* `30_Requirements_FR_and_NFR.md`
* `40_Architecture_Context.md`
* `41_Architecture_Containers.md`
* `42_Architecture_Components.md`
* `43_Architecture_Deployment.md`
* `44_Architecture_Runtime_Sequences.md`
* `50_Domain_Bounded_Contexts.md`
* `51_Ubiquitous_Language_Glossary.md`
* `60_Data_Logical_Model.md`
* `61_Data_Classification.md`
* `62_Integrations_Catalogue.md` *(links OpenAPI/AsyncAPI artefacts)*
* `63_Data_Retention_and_Erasure.md` *(conditional rules stub)*
* `70_Security_Threat_Model.md`
* `71_Security_Controls_and_Standards.md`
* `72_Secure_Config_and_Secrets.md`
* `73_Error_Catalogue.md`
* `80_Ops_Environments.md`
* `81_Ops_CI_CD.md`
* `82_Ops_Observability.md`
* `83_Ops_Runbooks.md`
* `84_Ops_SLOs_SLIs.md`
* `85_Backup_DR_BC.md`
* `86_Oncall_Escalation.md`
* `90_Testing_Strategy.md`
* `91_Traceability_Matrix.md`
* `92_Evidence_Ledger.md`
* `93_RBAC_Access_Model.md`
* `94_Dictionary_Index.md`
* `95_ID_Reference_Matrix.md`
* `96_Naming_Conventions.md`
* `97_Portal_<Code>_Sitemap.md` *(one per portal; e.g., `97_Portal_GA_Sitemap.md`)*
* `98_ADR_Index.md`
* *(optional page specs)* `PG_<Code>_<ModuleNN>_<SubN>_<slug>.md`

**Navigation footer (paste at bottom of every page):**

```md
← **Back:** <Prev Page>  
↑ **Up:** [Home](Home)  
→ **Next:** <Next Page>
```

---

## 2) Sidebar (lateral menu)

Create `_Sidebar.md` with a **two-level** menu:

```md
# Documentation

- [Home](Home)
- **Business**
  - [Business Overview](10_Business_Overview)
  - [Capabilities & Personas](20_Capabilities_and_Personas)
- **Requirements**
  - [FR & NFR Catalogue](30_Requirements_FR_and_NFR)
- **Architecture**
  - [System Context](40_Architecture_Context)
  - [Container View](41_Architecture_Containers)
  - [Runtime Sequences](44_Architecture_Runtime_Sequences)
  - [Deployment View](43_Architecture_Deployment)
- **Domain & Data**
  - [Bounded Contexts](50_Domain_Bounded_Contexts)
  - [Glossary — Ubiquitous Language](51_Ubiquitous_Language_Glossary)
  - [Logical Data Model](60_Data_Logical_Model)
  - [Data Classification](61_Data_Classification)
  - [Integrations Catalogue](62_Integrations_Catalogue)
  - [Data Retention & Erasure](63_Data_Retention_and_Erasure)
- **Security & Privacy**
  - [Threat Model](70_Security_Threat_Model)
  - [Controls & Standards](71_Security_Controls_and_Standards)
  - [Secure Config & Secrets](72_Secure_Config_and_Secrets)
  - [Error Catalogue](73_Error_Catalogue)
- **Operations**
  - [Environments](80_Ops_Environments)
  - [CI/CD](81_Ops_CI_CD)
  - [Observability](82_Ops_Observability)
  - [Runbooks](83_Ops_Runbooks)
  - [SLOs/SLIs](84_Ops_SLOs_SLIs)
  - [Backup/DR/BC](85_Backup_DR_BC)
  - [On-call & Escalation](86_Oncall_Escalation)
- **Testing & Quality**
  - [Testing Strategy](90_Testing_Strategy)
  - [Traceability Matrix](91_Traceability_Matrix)
  - [Evidence Ledger](92_Evidence_Ledger)
- **Portals (Sitemaps)**
  - [Global Admin — Sitemap](97_Portal_GA_Sitemap)
- **Governance**
  - [RBAC Access Model](93_RBAC_Access_Model)
  - [Dictionary (i18n) Index](94_Dictionary_Index)
  - [ID Reference Matrix](95_ID_Reference_Matrix)
  - [Naming Conventions](96_Naming_Conventions)
  - [ADR Index](98_ADR_Index)
```

---

## 3) Page Metadata & Anchors (mandatory)

Add to the top of **every** page:

```md
> **Status:** Draft | Approved | Deprecated  
> **Owner:** <Team/Person>  
> **Last updated:** YYYY-MM-DD  
> **Scope:** AS-IS
```

Use explicit anchors for deep links, e.g.:

```md
### Workflow: Tenant Onboard {#wf-tenant-onboard}
```

---

## 4) Global ID Policy

All IDs are **globally unique** across the platform (not scoped), ensuring reliable cross-references across portals/services/tests/docs.

**Allowed characters**

* Uppercase `A–Z`, digits `0–9`, underscore `_` for tokens like `PORTAL_*`.
* For dotted/kebab parts: `a–z`, digits, `-`, `.`
* Separator: colon `:` only (do not chain extra separators).

**Length limits**

* Max **64** chars per full ID (advised), **32** per segment (between `:`).

**Immutability & lifecycle**

* IDs never change. Deprecate in `95_ID_Reference_Matrix.md` with `status: deprecated` and `replaced_by`.

**Reserved prefixes**

* `TEST:` test cases, `ERR:` error codes, `SYS:` internal/system-use.

**Canonical ID kinds**

| Kind       | Pattern                             | Example                          |
| ---------- | ----------------------------------- | -------------------------------- |
| Portal     | `PORTAL_<SCOPE>`                    | `PORTAL_GLOBAL_ADMIN`            |
| Module     | `MOD:<PORTAL_CODE>:<NN>`            | `MOD:GA:01`                      |
| Page       | `PG:<PORTAL_CODE>:<NN>[.<N>]`       | `PG:GA:01.1`                     |
| UI Element | `UI:<PORTAL_CODE>:<NN>[.<N>]:<NN>`  | `UI:GA:01.1:05`                  |
| Action     | `ACT:<PORTAL_CODE>:<NN>[.<N>]:<NN>` | `ACT:GA:01.1:02`                 |
| Workflow   | `WF:<kebab>`                        | `WF:tenant-onboard`              |
| Event      | `EVT:<dotted.domain>`               | `EVT:tenant.created`             |
| Aggregate  | `AGG:<Name>`                        | `AGG:Tenant`                     |
| Metric     | `MET:<category>:<name>`             | `MET:fin:mrr`                    |
| Query      | `GQL:<Operation>`                   | `GQL:GetTenantList`              |
| SQL View   | `SQLV:<view_name>`                  | `SQLV:vw_tenant_financials`      |
| Test       | `TEST:<type>:<scope>:<slug>`        | `TEST:e2e:GA:01.1:create-tenant` |

Maintain/approve all IDs in `95_ID_Reference_Matrix.md`.

---

## 5) Layering

* **L0 Business:** `10_…`, `20_…` — value streams, personas/capabilities.
* **L1 Requirements:** `30_…` — FR/NFR (measurable scenarios).
* **L2 Architecture/Domain/Data:** `40_…`, `50_…`, `60_…`, `62_…` — context/containers/components/deployment; bounded contexts; models; integrations.
* **L3 Ops/Testing:** `80_…`, `83_…`, `84_…`, `90_…`, `91_…`, `92_…` — environments, runbooks, SLO/SLI, testing, traceability, evidence.

**AS-IS rule:** document observed behaviour only; no aspirational/future content.

---

## 6) Portal Sitemap Standard (per portal)

Create one file per portal: `97_Portal_<Code>_Sitemap.md` (e.g., `97_Portal_GA_Sitemap.md`).

**Header**

```md
# <Portal Name> — Portal Sitemap
**Portal ID:** PORTAL_<SCOPE> (Code `<PortalCode>`)  
**Purpose/Scope:** … • **Owner:** … • **Last updated:** YYYY-MM-DD
```

**Module Index**

```md
| Module ID | Name | Purpose | Key Pages | Domain Aggregates | Primary Metrics |
|-----------|------|---------|-----------|-------------------|-----------------|
| MOD:GA:01 | Tenants & Onboarding | … | PG:GA:01.1, PG:GA:01.2 | AGG:Tenant | MET:fin:mrr |
```

**Per-Page Spec (repeat for each page)**

```md
## Page: <Name>
**Page ID:** PG:<PortalCode>:<NN>[.<N>]  •  **Purpose:** …

### Data Sources
| Source ID | Type | Fields (key) | Notes |
|---|---|---|---|
| GQL:GetTenantList | GraphQL | tenantId, name … | … |

### UI Elements
| UI ID | Type (Table/Form/Button/Dropdown/Modal/Drawer/Toast/Chart) | Binds To | Shape (excerpt) | Privacy/PII | Notes |
|---|---|---|---|---|---|
| UI:GA:01.1:01 | Table | GQL:GetTenantList | [{…}] | N/A | Virtual scroll |

### Actions & Events
| Action ID | Label | Trigger | Event Emitted | Workflow | **Error Codes** | **Test IDs** |
|---|---|---|---|---|---|---|
| ACT:GA:01.1:01 | Create Tenant | Button | EVT:tenant.created | WF:tenant-onboard | ERR:AUTH:0001 | TEST:e2e:GA:01.1:create-tenant |

### Domain Aggregates
| Aggregate | R/W | Invariants |
|---|---|---|
| AGG:Tenant | R/W | status ∈ {active,suspended} |

### Metrics
| Metric ID | Description | Source |
|---|---|---|
| MET:fin:mrr | Monthly recurring revenue | Revenue service |

### RBAC Hooks
| Scope | Object ID | Permission | Notes |
|---|---|---|---|
| Portal | PORTAL_GLOBAL_ADMIN | view | Required to see portal |
| Page | PG:GA:01.1 | read/edit | Page-level gate |
| Action | ACT:GA:01.1:01 | execute | Endpoint/button gate |

### Dictionary Keys (i18n)
- Keys use `TXT:<ObjectID>:<field>` (e.g., `TXT:UI:GA:01.1:01.title`, `TXT:ACT:GA:01.1:01.label`).

### Validation/Rules
Field constraints, masking/PII flags.

### Test Hooks
How this page/action is asserted (e.g., test suite names, dashboards).

### Cross-Links
- Workflow: `[WF:tenant-onboard](44_Architecture_Runtime_Sequences#wf-tenant-onboard)`  
- Requirements: `[FR-101](30_Requirements_FR_and_NFR#fr-101)`  
- Metrics: `[MET:fin:mrr](82_Ops_Observability#metrics-finance)`
```

---

## 7) Dictionary (i18n)

* File: `94_Dictionary_Index.md` (index + links to locale JSONs).
* Keys: `TXT:<ObjectID>:<field>` — prefer concrete `UI:` / `ACT:`; `PG:` for page title/header; `TXT:ERR:<AREA>:<CODE>.message` for error messages.
* **Rule:** any new `UI:` or `ACT:` must add at least an English key.

---

## 8) Security & Privacy

* `70_Security_Threat_Model.md`: STRIDE/DFDs for critical flows.
* `71_Security_Controls_and_Standards.md`: control mapping.
* `72_Secure_Config_and_Secrets.md`: concrete dos/don’ts (no secrets in wiki, secret stores, rotation).
* `61_Data_Classification.md`: field-level PII tags and masking.
* `63_Data_Retention_and_Erasure.md`: **no regulated constraints now**; if a system requires rules, document them here and cross-link from Data Classification, Runbooks, Controls.

---

## 9) APIs & Integrations

* `62_Integrations_Catalogue.md` is the **directory**; specs are **source-of-truth in service repos**.
* REST uses **OpenAPI**; events/queues use **AsyncAPI**.
* Include a **Spec (link+version)** column; CI should validate specs (Spectral or official linters) and publish artefacts linked here.

**Integrations table:**

```md
| IF ID | System | Direction | Protocol | Auth | Spec (link+version) | Notes |
```

---

## 10) Error Catalogue

* `73_Error_Catalogue.md` centralises user/API-facing error IDs.
* Pattern: `ERR:<AREA>:<CODE>` (e.g., `ERR:AUTH:0001`, `ERR:RATE:0200`).
* Include **i18n keys**: `TXT:ERR:<AREA>:<CODE>.message`.
* Actions that may emit errors must reference relevant `ERR:` in portal tables and requirements.

**Error table:**

```md
| ERR ID        | Title               | User Message (i18n key)           | HTTP | Retry? | Owner | References |
|---------------|---------------------|-----------------------------------|------|--------|-------|------------|
| ERR:AUTH:0001 | Invalid credentials | TXT:ERR:AUTH:0001.message         | 401  | No     | IAM   | ACT:GA:01.1:01; FR-101 |
```

---

## 11) Testing, Traceability & Evidence

* `90_Testing_Strategy.md`: test pyramid, tools, data.
* `91_Traceability_Matrix.md`: **must** map chains: **Action → Event → Workflow → Aggregate → Metric → Test**, plus **Action→Error**, **Action→Test**.
* `92_Evidence_Ledger.md`: immutable links (CI runs, reports, dashboards, logs, screenshots with timestamps).

**Test IDs (required):**

* E2E/UI: `TEST:e2e:<portalCode>:<pgIndex>:<slug>`
* Contract/API: `TEST:contract:<service>:<operation>`
* Perf/Resilience: `TEST:perf:<area>:<scenario>`, `TEST:res:<area>:<fault>`

**Traceability rows (examples):**

```md
| Chain               | From              | To                                   | Evidence |
|---------------------|-------------------|--------------------------------------|----------|
| Action→Test         | ACT:GA:01.1:01    | TEST:e2e:GA:01.1:create-tenant       | Playwright run #123 |
| Action→Error        | ACT:GA:01.1:01    | ERR:AUTH:0001                        | Log snapshot |
| Workflow→Test       | WF:tenant-onboard | TEST:contract:TenantAPI:POST_/tenants| CI artefact link |
```

---

## 12) Operations

* `80_Ops_Environments.md`: env matrix, URLs, constraints.
* `81_Ops_CI_CD.md`: branching, build, release, promotion, rollback checklist, feature flags.
* `82_Ops_Observability.md`: dashboards, logs/metrics/traces, alert policies, **SLO IDs**.
* `83_Ops_Runbooks.md`: procedures, incident playbooks, verification checklists.
* `84_Ops_SLOs_SLIs.md`: numeric targets, ownership.
* `85_Backup_DR_BC.md`: backups, RPO/RTO, failover testing cadence.
* `86_Oncall_Escalation.md`: rota, escalation matrix, comms templates.

---

## 13) Governance & Naming

* `93_RBAC_Access_Model.md`: policy objects & permissions (Portal/Page/Action).
* `94_Dictionary_Index.md`: i18n keys and locale files.
* `95_ID_Reference_Matrix.md`: **ID registry** + deprecations.
* `96_Naming_Conventions.md`: filenames, headings, anchor rules, table style, British English.
* `98_ADR_Index.md` + `ADR_000x_<title>.md`: architecture decision records (one page per decision).

**ADR template:**

```md
# ADR_0001: <Decision title>
**Date:** YYYY-MM-DD • **Status:** Proposed/Accepted/Deprecated • **Owners:** …

## Context
…

## Decision
…

## Consequences
…

## References
…
```

---

## 14) Writing Rules

* **Voice:** factual, present tense; AS-IS only.
* **Evidence:** code/commit/log/dashboard links; screenshots redacted & timestamped.
* **Tables before prose;** anchors `{#…}` for key sections; British English.
* **No secrets** in the wiki.

---

## 15) PR Quality Gate (paste into PR template)

* [ ] Page metadata present (Status/Owner/Last updated/Scope).
* [ ] New/changed IDs registered in `95_ID_Reference_Matrix.md`.
* [ ] For any new `UI:`/`ACT:` → i18n `TXT:` keys added (`94_Dictionary_Index.md`).
* [ ] RBAC hooks updated (for `PG:`/`ACT:` where applicable).
* [ ] Cross-links added (Back/Up/Next + anchors).
* [ ] Mermaid renders; link/anchor checker passes; markdownlint passes.
* [ ] If API specs touched: OpenAPI/AsyncAPI lints pass; catalogue links updated.

---

## 16) CI & Lint (recommended)

* **markdownlint** (headings, links, width).
* **Link & anchor validator** (all wiki links + anchors).
* **Mermaid validation** (diagrams render).
* **Spec validation**: OpenAPI/AsyncAPI linters (for `62_…` linked specs).
* **Orphan page check**: every page must be linked from `_Sidebar.md` or `Home.md`.

---

## 17) `Home.md` (starter content)

```md
# Current System — Documentation Home

Welcome. This wiki documents the **AS-IS** (current) behaviour of the platform.

## Start Here
- [Business Overview](10_Business_Overview)
- [System Context](40_Architecture_Context)
- [Global Admin — Sitemap](97_Portal_GA_Sitemap)

## Contributing
- Keep pages concise and evidence-linked.
- Every page: **Status • Owner • Last updated • Scope: AS-IS**.
- See [Naming Conventions](96_Naming_Conventions) and [ID Reference Matrix](95_ID_Reference_Matrix).
```

---

## 18) File Inventory (what each mandatory file contains)

| File                                    | Purpose (what lives here)                                                                             |
| --------------------------------------- | ----------------------------------------------------------------------------------------------------- |
| `Home.md`                               | Landing page, quick links, contribution notes.                                                        |
| `10_Business_Overview.md`               | Vision, value streams, KPIs, stakeholders.                                                            |
| `20_Capabilities_and_Personas.md`       | Capabilities ↔ personas map; business workflows (intent level).                                       |
| `30_Requirements_FR_and_NFR.md`         | FRs and measurable NFR scenarios; references to errors and workflows.                                 |
| `40_Architecture_Context.md`            | C4 System Context (externals, trust boundaries).                                                      |
| `41_Architecture_Containers.md`         | C4 Containers (APIs, services, DBs, queues, IDP, storage).                                            |
| `42_Architecture_Components.md`         | Key component breakdowns where helpful.                                                               |
| `43_Architecture_Deployment.md`         | Environments, regions, networks, certificates, runtime hosts.                                         |
| `44_Architecture_Runtime_Sequences.md`  | Sequence diagrams (technical workflows), e.g., sign-in, onboarding.                                   |
| `50_Domain_Bounded_Contexts.md`         | Bounded contexts & context map.                                                                       |
| `51_Ubiquitous_Language_Glossary.md`    | Domain terms, acronyms, definitions.                                                                  |
| `60_Data_Logical_Model.md`              | Logical/ER data model of legacy DBs.                                                                  |
| `61_Data_Classification.md`             | PII classification, masking rules, privacy flags.                                                     |
| `62_Integrations_Catalogue.md`          | Upstream/downstream systems; **links to OpenAPI/AsyncAPI artefacts** & versions.                      |
| `63_Data_Retention_and_Erasure.md`      | **Conditional** retention/erasure rules; link if/when applicable.                                     |
| `70_Security_Threat_Model.md`           | STRIDE/DFDs for critical flows.                                                                       |
| `71_Security_Controls_and_Standards.md` | Control mapping (e.g., ISO/APP); policy references.                                                   |
| `72_Secure_Config_and_Secrets.md`       | Secrets management, rotation, secure config checklist.                                                |
| `73_Error_Catalogue.md`                 | `ERR:*` registry (generic/common; extend per project); i18n message keys.                             |
| `80_Ops_Environments.md`                | Environment matrix, URLs, constraints.                                                                |
| `81_Ops_CI_CD.md`                       | Branching, builds, releases, **rollback**, **feature flags**.                                         |
| `82_Ops_Observability.md`               | Dashboards, logs/metrics/traces; alert policies; SLO IDs.                                             |
| `83_Ops_Runbooks.md`                    | Routine procedures, incident playbooks, verification steps.                                           |
| `84_Ops_SLOs_SLIs.md`                   | Targets & definitions (availability, latency, error budgets).                                         |
| `85_Backup_DR_BC.md`                    | Backup policies, RPO/RTO, DR tests, business continuity.                                              |
| `86_Oncall_Escalation.md`               | Rota, escalation paths, comms templates.                                                              |
| `90_Testing_Strategy.md`                | Test pyramid, tools, data, environments.                                                              |
| `91_Traceability_Matrix.md`             | Chains: **Action→Event→Workflow→Aggregate→Metric→Test**, plus **Action→Error**, **Action→Test**.      |
| `92_Evidence_Ledger.md`                 | Immutable links to CI runs, reports, dashboards, logs, screenshots.                                   |
| `93_RBAC_Access_Model.md`               | Policy objects & permissions (Portal/Page/Action); role profiles.                                     |
| `94_Dictionary_Index.md`                | i18n keys (`TXT:`), locales, and guidelines.                                                          |
| `95_ID_Reference_Matrix.md`             | **ID registry** + deprecations, global policy, reserved prefixes.                                     |
| `96_Naming_Conventions.md`              | Filenames, headings, anchors, table style, British English rules.                                     |
| `97_Portal_<Code>_Sitemap.md`           | Portal menu → Modules → Pages → UI → Actions, with RBAC, i18n, workflows, metrics, validation, tests. |
| `98_ADR_Index.md`                       | Register of architecture decisions, linking to `ADR_000x_<title>.md`.                                 |

---

## 19) FAQs

**Why “AS-IS” in page metadata?** It explicitly frames content as current behaviour (no future intent).
**How deep should `_Sidebar.md` go?** Top-1 sections + a few top-2 items per section (3–5).
**Where do workflows live?** Business intent flows in `20_…`; technical sequences in `44_…`; portal pages link to both.
**Where do API specs live?** In service repos (source of truth). Catalogue links/versions live in `62_…`.

---

## 20) Documentation Structure Extensions

### Optional Extended Documentation

The guide allows for optional extensions in specific number ranges:

| Range | Purpose | Examples |
|-------|---------|----------|
| 11-19 | Business Extensions | Personas, Strategy, Pricing, SWOT |
| 52-59 | Domain/Data Extensions | State machines, Events, Aggregates |
| 64-69 | Governance Extensions | Compliance roadmap, Quality gates, RFCs |
| 87-89 | Ops Extensions | Playbooks, Data exports, Procedures |
| 99 | Future State | Vision, PRDs, TO-BE documentation |

### Portal Page Organization

Portal-specific pages use the `PG_` prefix pattern:
- Format: `PG_<Portal>_<Number>_<Name>.md`
- Examples: `PG_GA_22_Plans_Catalog.md`, `PG_TW_35_Ask.md`

### AS-IS vs TO-BE Separation

- **AS-IS Documentation:** Current deployed system only (main wiki)
- **TO-BE Documentation:** Future state in separate directory (99_Future_State/)
- **Mixed content:** Forbidden - maintain clear separation

---

## 21) Validation & Compliance

### Required vs Optional Matrix

**Core Required Files (Must Have):**
- 00, 10, 20, 30, 40-44, 50-51, 60-63, 70-73, 80-86, 90-98

**Conditionally Required:**
- Portal sitemaps (97_Portal_*) - one per portal
- ADR files - when architectural decisions exist

**Optional Extensions:**
- Business detail (11-19)
- Technical detail (45-49, 52-59)
- Governance extras (64-69)
- Additional ops (87-89)

### Test Coverage Mandate

Every key element MUST have test coverage:
- **Actions (`ACT:`)** → ≥1 `TEST:e2e`
- **Workflows (`WF:`)** → ≥1 `TEST:contract`
- **Aggregates (`AGG:`)** → ≥1 `TEST:unit`

### CI Validation Checks

Run `./validate_docs.sh` to check:
- No duplicate numbering (except 97 for portals)
- All required files present
- Metadata headers complete
- Navigation footers in place
- No unauthorized 100+ series files

---

## 22) Visualization Best Practices

### When to Use Diagrams

**Always prefer visual-first approach:** Show the flow/structure with a diagram, then explain with text.

| Diagram Type | Use When | Example Docs | Tools |
|--------------|----------|--------------|-------|
| **Sequence Diagram** | Showing interactions between systems/components over time | [Runtime Sequences](44_Architecture_Runtime_Sequences), [Summary Posts](89f_Playbook_Summary_Posts) | Mermaid `sequenceDiagram` |
| **Flowchart** | Showing decision trees, business processes, user journeys | [Pricing Decision Tree](17_Pricing_Model), [User Flows](PG_TW_88_Summary_Settings) | Mermaid `graph TB` |
| **Class/Aggregate Diagram** | Showing domain models, entity relationships | [Domain Contexts](50_Domain_Bounded_Contexts), [Data Model](60_Data_Logical_Model) | Mermaid `classDiagram` |
| **State Diagram** | Showing entity lifecycle, status transitions | [State Transitions](53_State_Transitions) | Mermaid `stateDiagram` |
| **Architecture Diagram** | Showing system structure, containers, deployment | [Architecture Context](40_Architecture_Context), [Containers](41_Architecture_Containers) | Mermaid `graph` |
| **Timeline/Gantt** | Showing phasing, roadmap, schedules | [Strategy Phasing](16_Strategy_Phasing) | Mermaid `gantt` |

### Mermaid Syntax Quick Reference

**Sequence diagram:**
```markdown
\`\`\`mermaid
sequenceDiagram
    participant User
    participant API
    User->>API: Request
    API-->>User: Response
\`\`\`
```

**Flowchart:**
```markdown
\`\`\`mermaid
graph TB
    A[Start] --> B{Decision?}
    B -->|Yes| C[Action 1]
    B -->|No| D[Action 2]
\`\`\`
```

**State diagram:**
```markdown
\`\`\`mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Published
    Published --> Archived
\`\`\`
```

### Diagram Quality Standards

**Required elements:**
- Clear labels on all nodes
- Directional arrows showing flow
- Legend if using colors/symbols
- Title or caption explaining purpose

**Good practices:**
- Keep diagrams focused (single purpose)
- Use consistent styling across docs
- Include both high-level and detailed views where appropriate
- Show error/exception paths in workflows

---

## 23) SDK & Integration Documentation Standards

For documenting SDKs, APIs, and integrations (like [SDK Widgets](47b_SDK_Embeddable_Widgets), [LNHub Integration](99_Future_State/127_Integration_LNHub_LMS)).

### Required Sections

1. **Quick Start** - Copy-paste code that works immediately
2. **Authentication** - How to get and use credentials
3. **Code Examples** - Real, runnable examples
4. **Error Handling** - Common errors and solutions
5. **API Reference** - Endpoint documentation
6. **Use Cases** - Concrete scenarios with code

### Code Example Standards

**Must be:**
- ✅ **Runnable** - Copy-paste should work
- ✅ **Complete** - Include imports, setup, cleanup
- ✅ **Realistic** - Use realistic data, not "foo/bar"
- ✅ **Commented** - Explain non-obvious parts

**Example (good):**
```javascript
// Initialize SDK with your API key
SigmaSDK.init({
    apiKey: 'sk_live_abc123...',  // Get from Settings → API Keys
    theme: 'light'
});

// Render engagement widget
SigmaSDK.render('engagement', {
    container: '#engagement-widget',  // CSS selector
    period: '7d',                      // Last 7 days
    showComparison: true              // Show % change
});
```

**Example (bad):**
```javascript
// Initialize
sdk.init(key);
sdk.render('widget');
```

### Authentication Documentation

**Always include:**
- How to generate credentials (step-by-step with screenshots)
- Security best practices (what NOT to do)
- Credential types and when to use each
- Revocation/rotation process

### Error Handling

**Document:**
- All possible error codes
- Causes for each error
- Step-by-step solutions
- Code examples showing try/catch

**Example:**
```markdown
| Error Code | Cause | Solution |
|------------|-------|----------|
| `SIGMA_AUTH_INVALID` | API key wrong or revoked | Check key in portal Settings → API Keys |
| `SIGMA_RATE_LIMIT` | Too many requests | Upgrade tier or implement exponential backoff |
```

### API Endpoint Documentation

**Required fields:**
- Method (GET/POST/etc)
- URL with parameters
- Request headers
- Request body (JSON schema)
- Response format (JSON example)
- Error responses
- Rate limits

**Example:**
```markdown
#### GET /api/public/stats/:tenantId/engagement

**Authentication:** Bearer token in `Authorization` header

**Response:**
\`\`\`json
{
    "period": { "start": "2025-09-23T00:00:00Z", "end": "2025-09-30T00:00:00Z" },
    "metrics": {
        "messages": { "current": 1247, "previous": 1084, "change": 15.04 }
    }
}
\`\`\`
```

---

← **Back:** [Home](Home)
↑ **Up:** [Home](Home)
→ **Next:** [Business Overview](10_Business_Overview)
