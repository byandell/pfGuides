---
title: AI & Execution Harness
parent: ATNI Task Force
grand_parent: Tool Guides
nav_order: 5
---

# ATNI Task Force: Agent & Build Harness

`atni-task-force` pairs a strict **AI agent harness** (`CLAUDE.md` + `DATA-TIERS.md`) with a deterministic **local Python build and staleness harness** (`scripts/rebuild_all.py`) so Tier-1 network drafts never leak into the published `site/` artifact.

---

## 1. Agent & AI Governance Harness

- **Working rules (`CLAUDE.md` & `DATA-TIERS.md`)**: Every agent session starts with non-negotiable tier rules: hold T0/T1 only, keep `planning-T1/`, `files-unsorted/`, and `work/` gitignored, write public drafts strictly from T0 inputs in `work/public-drafts/`, and work on branches rather than pushing directly to `main`.
- **Human-reviewed external AI screening**: Sending T1 text to any external AI service (such as `scripts/jev_release_screen.py`) requires explicit owner direction, a semantic human review of the actual payload (since distinctive projects or roles can identify a Nation without naming it), and an entry in `planning-T1/AI-PROCESSING-LOG.md`.
- **Screening is never release**: Automated name screening (`--hold-terms`) is treated as a floor, not clearance; moving material from T1 to T0 requires a separate owner decision recorded in `planning-T1/RELEASE-LOG.md`.

---

## 2. Deterministic Build & Verification Harness

| Component | Command / Script | Purpose |
| :--- | :--- | :--- |
| **Ordered build & staleness check** | `python scripts/rebuild_all.py [--check]` | Runs claim compilation, data plates, resource model, Explorer, home copies, library strip, claim references, briefing HTML/PDF, and metadata in dependency order; `--check` exits non-zero naming any stale output without writing. |
| **Claim-reference integrity** | `scripts/pour_claim_refs.py`, `scripts/number_audit.py` | Refuses any `.cr` mark whose claim does not hold; audits prose numbers lacking claim IDs. |
| **Sovereignty & public boundary** | `scripts/check_t1_leak.py`, `scripts/validate_public.py` | Local 10-word T1 shingle leak check (`exit 1` blocks, `exit 3` flags derived docs) plus CI-enforced public schema, link, house-style, and zero-tracker checks. |
| **Unit, DOM & a11y checks** | `pytest -q -rs tests`, `scripts/page_check.js`, `scripts/a11y_check.js`, `scripts/capture.js` | Verifies plates, resource model, briefing PDF freshness, font coverage (`test_fonts.py`), jsdom plate checks, and browser accessibility checkpoints. |

---

[AI & Execution Harnesses Roadmap](../topics/harness.md) | [ATNI Task Force](README.md) | [Back to pfGuides](../README.md)
