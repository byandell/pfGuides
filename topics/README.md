---
title: Topics
nav_order: 3
has_children: true
---

# Topic Roadmaps

Cross-tool synthesis and roadmaps for the nine [ATNI Climate](https://github.com/atniclimate/) repositories documented in `pfGuides`. Each topic page summarizes and compares the per-tool guides (`<tool>/<topic>.md`) and bridges them to the generalized reference handbooks in [DocumentTools](https://byandell.github.io/DocumentTools/).

- [Core Topic Roadmaps (Backed by `<tool>/<topic>.md`)](#core-topic-roadmaps-backed-by-tooltopicmd)
- [Cross-Cutting Topic Roadmaps (`topics/` Synthesis)](#cross-cutting-topic-roadmaps-topics-synthesis)
- [Portfolio Coverage Matrix (9 Tools × 4 Core Topics)](#portfolio-coverage-matrix-9-tools--4-core-topics)
- [How Topics Complement `DocumentTools`](#how-topics-complement-documenttools)

---

## Core Topic Roadmaps (Backed by `<tool>/<topic>.md`)

| Order | Topic | Portfolio Focus | Abstracted `DocumentTools` Companion |
| :--- | :--- | :--- | :--- |
| 1 | **[Repository Design](design.md)** | Archetypes, publish roots, `.gitignore` allowlists, AI metadata (`AGENTS.md`/`CLAUDE.md`/`llms.txt`), and synthetic-monorepo fit | [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design/), [Design a Metarepo](https://byandell.github.io/DocumentTools/github/design/metarepo/), [Multi-Folder Workspaces](https://byandell.github.io/DocumentTools/github/design/workspace/) |
| 2 | **[Deploy](deploy.md)** | Publishing spectrum from local-only Rust binaries to zero-build `docs/`/`site/`, local Python exports, Vite CI, and Cloudflare Workers | [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), [Serverless Slide Deck](https://byandell.github.io/DocumentTools/quarto/serverless.html) |
| 3 | **[Data Access](access.md)** | Runtime data flows from air-gapped local files and SQLite-WASM to build-time pulls, live agency feeds, and keyed edge proxies | [Access Data](https://byandell.github.io/DocumentTools/datasci/access/) |
| 4 | **[Data Sovereignty](sovereign.md)** | TSDF v0.9.8 adoption across all 9 repos, technical boundary gates, zero-telemetry practices, and portfolio governance roadmap | [Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign/), [TSDF Interactive Site](https://atniclimate.github.io/TieredSovereignDataFramework/) |

---

## Cross-Cutting Topic Roadmaps (`topics/` Synthesis)

These four roadmaps synthesize recurring engineering and governance patterns across all nine repositories (with selective per-tool `harness.md` deep dives for `ocr-engine-next`, `atni-task-force`, `climate-curriculum`, and `climate-action-taskforce`):

| Order | Topic | Portfolio Focus | Related `DocumentTools` & Topic Guides |
| :--- | :--- | :--- | :--- |
| 5 | **[AI & Execution Harnesses](harness.md)** | Agent harnesses (`AGENTS.md`, `CLAUDE.md`, `.claude/`, `llms.txt`, AI logs) and deterministic execution harnesses (`ocr-engine-next`, `ResIST`, `atni-task-force`) | [What is an AI Harness?](https://byandell.github.io/DocumentTools/AI/tools/harness/), [Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/tools/harness/#harness-for-document-content-analysis) |
| 6 | **[Quality Gates & Verification](gates.md)** | Multi-stage verification: pre-commit hooks, static leak scanners, CI gates, live post-deploy probes, and browser SHA-256 checks | [Quality Gates & Post-Deploy Verification](https://byandell.github.io/DocumentTools/github/pages/gates/), [Deploy](deploy.md) |
| 7 | **[Licensing & Provenance](provenance.md)** | Noncommercial/stewardship licenses, `CITATION.cff`, attribution notices, non-inference rules, and IEEE 2890-2025 provenance | [Stewardship Licensing, Citation & Provenance](https://byandell.github.io/DocumentTools/datasci/sovereign/#stewardship-licensing-citation--provenance), [Data Sovereignty](sovereign.md) |
| 8 | **[Design System & Accessibility](ui.md)** | Shared ATNI typography & editorial style, WCAG 2.2 AA / axe audits, presenter/classroom modes, and low-connectivity UX | [Offline-First & Accessible Static UX](https://byandell.github.io/DocumentTools/github/pages/serverless/#offline-first--accessible-static-ux), [Data Access](access.md) |

---

## Portfolio Coverage Matrix (9 Tools × 4 Core Topics)

Prefer to browse by repository instead of by topic? See [Tool Guides](../tools.md).

| Tool | Design | Deploy | Data Access | Data Sovereignty |
| :--- | :---: | :---: | :---: | :---: |
| **[TERRA](../TERRA/README.md)** | [design](../TERRA/design.md) | [deploy](../TERRA/deploy.md) | [access](../TERRA/access.md) | [sovereign](../TERRA/sovereign.md) |
| **[Dynamic Drought Module](../dynamic-drought-module/README.md)** | [design](../dynamic-drought-module/design.md) | [deploy](../dynamic-drought-module/deploy.md) | [access](../dynamic-drought-module/access.md) | [sovereign](../dynamic-drought-module/sovereign.md) |
| **[Policy Sentinel](../policy-sentinel/README.md)** | [design](../policy-sentinel/design.md) | [deploy](../policy-sentinel/deploy.md) | [access](../policy-sentinel/access.md) | [sovereign](../policy-sentinel/sovereign.md) |
| **[ResIST](../ResIST/README.md)** | [design](../ResIST/design.md) | [deploy](../ResIST/deploy.md) | [access](../ResIST/access.md) | [sovereign](../ResIST/sovereign.md) |
| **[Tiered Sovereign Data Framework](../TieredSovereignDataFramework/README.md)** | [design](../TieredSovereignDataFramework/design.md) | [deploy](../TieredSovereignDataFramework/deploy.md) | [access](../TieredSovereignDataFramework/access.md) | [sovereign](../TieredSovereignDataFramework/sovereign.md) |
| **[ATNI Task Force](../atni-task-force/README.md)** | [design](../atni-task-force/design.md) | [deploy](../atni-task-force/deploy.md) | [access](../atni-task-force/access.md) | [sovereign](../atni-task-force/sovereign.md) |
| **[Climate Action Taskforce](../climate-action-taskforce/README.md)** | [design](../climate-action-taskforce/design.md) | [deploy](../climate-action-taskforce/deploy.md) | [access](../climate-action-taskforce/access.md) | [sovereign](../climate-action-taskforce/sovereign.md) |
| **[Climate Curriculum](../climate-curriculum/README.md)** | [design](../climate-curriculum/design.md) | [deploy](../climate-curriculum/deploy.md) | [access](../climate-curriculum/access.md) | [sovereign](../climate-curriculum/sovereign.md) |
| **[OCR Engine Next](../ocr-engine-next/README.md)** *(private)* | [design](../ocr-engine-next/design.md) | [deploy](../ocr-engine-next/deploy.md) | [access](../ocr-engine-next/access.md) | [sovereign](../ocr-engine-next/sovereign.md) |

---

## How Topics Complement `DocumentTools`

```mermaid
flowchart LR
  TOOLS["Per-Tool Guides<br/>pfGuides/&lt;tool&gt;/&lt;topic&gt;.md<br/>(Exact files, scripts &amp; workflows)"]
  TOPICS["Topic Roadmaps<br/>pfGuides/topics/&lt;topic&gt;.md<br/>(9-repo comparison, links &amp; gaps)"]
  DT["DocumentTools<br/>byandell.github.io/DocumentTools<br/>(Generalized concepts &amp; handbooks)"]

  TOOLS -->|"synthesize across 9 repos"| TOPICS
  TOPICS -->|"distill reusable patterns"| DT
  DT -.->|"general concepts &amp; archetypes"| TOPICS
```

- **`<tool>/<topic>.md`** records the exact scripts, paths, and workflows of a single repository.
- **`topics/<topic>.md`** compares all nine ATNI Climate repos side-by-side, highlights cross-repo dependencies, and tracks portfolio-level convergence and gaps.
- **`DocumentTools`** abstracts those lessons into general-purpose guides for any data scientist or developer without tying them to ATNI portfolio tracking.

---

[Tool Guides](../tools.md) | [Back to pfGuides](../README.md)
