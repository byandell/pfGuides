---
title: AI & Execution Harnesses
parent: Topics
nav_order: 5
---

# AI & Execution Harnesses Roadmap

Portfolio-wide synthesis of **harness engineering** across the nine ATNI Climate repositories — covering both **AI agent harnesses** (instruction files, project skills, and AI governance guardrails) and **deterministic execution harnesses** (preflight, staging, checksums, and recovery so material content never silently disappears). For the conceptual framing and the detailed `ocr-engine-next` content-analysis harness, see [What is an AI Harness?](https://byandell.github.io/DocumentTools/AI/tools/harness/) and [Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/tools/harness/#harness-for-document-content-analysis).

- [Two Sides of Harness Engineering in ATNI Climate](#two-sides-of-harness-engineering-in-atni-climate)
- [Portfolio Harness Matrix Across All 9 Tools](#portfolio-harness-matrix-across-all-9-tools)
- [AI Governance & Attribution Guardrails](#ai-governance--attribution-guardrails)
- [Roadmap & Convergence Notes](#roadmap--convergence-notes)

---

## Two Sides of Harness Engineering in ATNI Climate

```mermaid
flowchart LR
  subgraph Agent["1. Agent / LLM Harness (Authoring Time)"]
    Rules["Repo Instructions &amp; Skills<br/>AGENTS.md · CLAUDE.md · .claude/ · llms.txt"]
    Bounds["AI Governance &amp; Privacy<br/>T1 no-training · AI-PROCESSING-LOG · no AI credits"]
  end

  subgraph Exec["2. Execution &amp; Assurance Harness (Build / Runtime)"]
    Pre["Diagnostics &amp; Preflight<br/>doctor · preflight · --check · netguard"]
    Det["Deterministic Work &amp; Staging<br/>SHA-256 keys · ALLOW-list export · commit markers"]
    Eval["Verification &amp; Provenance<br/>no_egress · synthetic fixtures · IEEE 2890 ledger"]
    Pre --> Det --> Eval
  end

  Agent -->|"constrains authoring &amp; changes"| Exec
```

---

## Portfolio Harness Matrix Across All 9 Tools

| Tool | Agent / LLM Harness | Deterministic Execution & Assurance Harness | Reference Guides |
| :--- | :--- | :--- | :--- |
| **OCR Engine Next** *(private)* | `DEVELOPER.md`, `docs/DECISIONS.md` (Decision D6 separates engineering terms from governance tiers) | Full 11-part local content-analysis harness: `doctor`, `preflight`, SHA-256 work keys, staged commit markers, resume, failure scoping, `no_egress`, evaluation schemas, IEEE 2890 ledger | [harness](../ocr-engine-next/harness.md), [sovereign](../ocr-engine-next/sovereign.md) |
| **ATNI Task Force** | `CLAUDE.md` + `DATA-TIERS.md`; T1 external AI screening requires owner direction, semantic human review & `AI-PROCESSING-LOG.md` | `scripts/rebuild_all.py` (ordered pipeline with `--check` staleness detection), `pour_claim_refs.py`, `check_t1_leak.py`, `validate_public.py` | [harness](../atni-task-force/harness.md), [sovereign](../atni-task-force/sovereign.md) |
| **Climate Curriculum** | `CLAUDE.md` + `.claude/` skills (`cc-release-check`, `cc-slide-change`), strict voice/placeholder rules, no AI attribution in commits | `source/build.py --check`, `tools/check.py` (zero-network & editorial gate), `tools/probe.js` (Playwright layout probe) | [harness](../climate-curriculum/harness.md), [deploy](../climate-curriculum/deploy.md) |
| **Climate Action Taskforce** | `AGENTS.md` (disjoint subagent delegation, single Git-index integrator, no AI/model credits or co-author trailers) | `scripts/fetch_context.py` (SHA-256 receipts), `scripts/validate_public.py`, `tests/presenter-fit.mjs` | [harness](../climate-action-taskforce/harness.md), [deploy](../climate-action-taskforce/deploy.md) |
| **ResIST** | Data models enforce `FORBIDDEN_PROVENANCE` (rejecting AI-generated text); verbatim resolution quoting | Offline `netguard.install()`, manifest-derived tiers, locked journaled `exchange/pages/` staging, `db_sha256` verification | [deploy](../ResIST/deploy.md), [sovereign](../ResIST/sovereign.md) |
| **Dynamic Drought Module** | `llms.txt` (machine-readable repo summary) + `DEVELOPER.md` | `npm run gate`, build SHA/nonce stamping (`DDM_BUILD_SHA`), `strip:sourcemaps`, post-deploy `verify-live.yml` | [design](../dynamic-drought-module/design.md), [deploy](../dynamic-drought-module/deploy.md) |
| **Policy Sentinel** | Structured `config/`, `schemas/`, `reference/local-use.md` boundaries | `finish-demo-build.mjs`, `check-pages-files.mjs`, Nation-name SHA-256 probes, `verify-demo-browser.mjs` | [design](../policy-sentinel/design.md), [deploy](../policy-sentinel/deploy.md) |
| **TERRA** | Root `/*` `.gitignore` allowlist keeps all local prompts and agent configs out of Git | Isolated `site/` publication via `pages.yml`; zero build pipeline | [design](../TERRA/design.md), [deploy](../TERRA/deploy.md) |
| **Tiered Sovereign Data Framework** | Defines the portfolio-wide **AI/ML tier policy** (T0 permitted, T1 network approval, T2 per agreement, T3 prohibited) | Read-only archived standard (`standard/TSDF-Standard-v0.9.8.md`); zero runtime processing | [sovereign](../TieredSovereignDataFramework/sovereign.md) |

---

## AI Governance & Attribution Guardrails

Four cross-repo conventions recur wherever AI coding or analysis tools touch ATNI repositories:

1. **Public availability is not AI training consent**: Stated explicitly in `TieredSovereignDataFramework`, `climate-action-taskforce`, and `atni-task-force`; T1–T3 material is never used for AI training.
2. **Human-in-the-loop screening & release**: `atni-task-force` treats automated name screening (`jev_release_screen.py --hold-terms`) as a floor, never clearance; external AI review requires semantic human inspection and an `AI-PROCESSING-LOG.md` entry.
3. **No generative alteration of authoritative records**: `ResIST` blocks AI-generated provenance in code (`FORBIDDEN_PROVENANCE`), and `climate-curriculum` forbids filling Tribal placeholders without Nation confirmation.
4. **Clean commit attribution**: Both `climate-curriculum` (`CLAUDE.md`) and `climate-action-taskforce` (`AGENTS.md`) explicitly prohibit AI/model credits, generated-by notices, or AI co-author trailers in repository commits.

---

## Roadmap & Convergence Notes

- **Unify agent entry points**: Pair existing `CLAUDE.md` / `llms.txt` / `DEVELOPER.md` files with short, consistent `AGENTS.md` pointers so any coding agent finds build and gate commands immediately.
- **Reuse `.claude/` / `.agents/skills/` patterns**: `climate-curriculum`'s `cc-release-check` skill and `pfGuides`'s reliance on `DocumentTools` companion skills show how repeatable release harnesses can be shared across repos without copy-pasting prompts.
- **Extend `--check` staleness harnesses**: `atni-task-force`'s `rebuild_all.py --check` and `climate-curriculum`'s `build.py --check` provide a clean model for proving generated static outputs match their sources before any push.

---

[Topics](README.md) | [Data Sovereignty](sovereign.md) | [Quality Gates & Verification](gates.md) | [Back to pfGuides](../README.md)
