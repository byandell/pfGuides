---
title: AI & Execution Harness
parent: Climate Action Taskforce
grand_parent: Tool Guides
nav_order: 5
---

# Climate Action Task Force: Multi-Agent & Verification Harness

`climate-action-taskforce` uses a root **`AGENTS.md` multi-agent orchestration harness** paired with receipt-backed offline data preparation and local boundary validation (`scripts/validate_public.py`, `tests/presenter-fit.mjs`).

---

## 1. Multi-Agent Orchestration Harness (`AGENTS.md`)

- **Context & handoff discipline**: Agents start by reading `docs/STATUS.md`, `docs/PROJECT-BRIEF.md`, `docs/BUILD-PLAN.md`, and `docs/DATA-CONTRACTS.md` (updating the single `docs/STATUS.md` at meaningful handoffs), while treating `docs/discovery/` notes as dated evidence rather than permanent restrictions.
- **Disjoint subagent delegation**: Authorizes broad subagent waves for bounded searches, data extraction, presentation sections, and focused reviews, with the **orchestrator acting as integrator and sole Git-index writer** to avoid concurrent index conflicts.
- **Product & sovereignty boundaries**:
  - Treats source repos as read-only inputs, never ingesting sealed records, TEK, or private Nation-supplied files.
  - Resolves scientific uncertainty by narrowing claims and retaining missingness rather than fabricating values.
  - Preserves source/license attribution while prohibiting AI/model/bot credits, generated-by labels, or AI co-author trailers.
  - Leaves commits, pushes, remote creation, and Pages publication strictly to owner authorization.

---

## 2. Targeted Verification & Integrity Harness

| Component | Script / Mechanism | Purpose |
| :--- | :--- | :--- |
| **Smallest-check discipline** | Focused `tests/*.py` & `tests/*.test.js` | Runs targeted unit checks for changed aggregation, joins, date handling, missingness, and public-field projection rather than running full browser suites on every edit. |
| **Authoring-time SHA-256 receipts** | `scripts/fetch_context.py`, `scripts/prepare_*.py` | Pulls public sources once locally into gitignored `work/` with recorded SHA-256 receipts before projecting sanitized JSON into `site/data/`. |
| **Public-boundary gate** | `scripts/validate_public.py` | Verifies allowed file extensions, zero leaked local paths or credentials, valid relative links, PDF integrity, and 575-Nation data completeness inside `site/`. |
| **Integrated presenter check** | `tests/presenter-fit.mjs` + browser `catalog.js` | Runs one integrated headless layout check at the finished local presentation boundary; at runtime, `catalog.js` verifies byte length and `SHA-256` digests on lazy-loaded shards. |

---

[AI & Execution Harnesses Roadmap](../topics/harness.md) | [Climate Action Taskforce](README.md) | [Back to pfGuides](../README.md)
