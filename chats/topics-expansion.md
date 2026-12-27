---
title: Topics Expansion Plan
parent: Chats
nav_order: 3
---

# Plan: Expanding `pfGuides/topics/` with 4 Cross-Cutting Roadmaps

Record of approved decisions for adding four cross-cutting, `topics/`-only roadmaps (`harness.md`, `gates.md`, `provenance.md`, `ui.md`) beneath the four core per-tool topics (`design.md`, `deploy.md`, `access.md`, `sovereign.md`).

## Approved Decisions

- **`topics/`-only syntheses**: Keep per-tool folders (`<tool>/`) focused on the four core guides (`deploy`, `access`, `sovereign`, `design`) while synthesizing four cross-cutting engineering and governance themes solely in `topics/`.
- **Focused naming (`harness.md`)**: Use `harness.md` (`AI & Execution Harnesses`) rather than `ai.md` to align directly with [DocumentTools: What is an AI Harness?](https://byandell.github.io/DocumentTools/AI/harness/) and [Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/harness/#harness-for-document-content-analysis), covering both agent/LLM harnesses and deterministic execution harnesses.
- **Empirical sibling verification**: Verified root `LICENSE` headers across the public sibling repos (confirming `PolyForm Noncommercial 1.0.0`, `DDM Community License 1.0`, `CC BY-NC-SA 4.0`, `All rights reserved`, and the three public repos currently without a root `LICENSE` file) along with `atni-task-force/CLAUDE.md` and `climate-action-taskforce/AGENTS.md`, while respecting the `ocr-engine-next` sovereignty boundary.
- **Plan archive**: Recorded here in `chats/topics-expansion.md` alongside [Topics Roadmap Plan](topics-roadmap-plan.md).

## Expanded `Topics` Hierarchy

```text
Topics (topics/README.md, nav_order: 3)
├── Repository Design (topics/design.md, nav_order: 1)          [Core]
├── Deploy (topics/deploy.md, nav_order: 2)                     [Core]
├── Data Access (topics/access.md, nav_order: 3)                [Core]
├── Data Sovereignty (topics/sovereign.md, nav_order: 4)        [Core]
├── AI & Execution Harnesses (topics/harness.md, nav_order: 5)  [Cross-Cutting]
├── Quality Gates & Verification (topics/gates.md, nav_order: 6)[Cross-Cutting]
├── Licensing & Provenance (topics/provenance.md, nav_order: 7) [Cross-Cutting]
└── Design System & Accessibility (topics/ui.md, nav_order: 8)  [Cross-Cutting]
```

---

[Back to Chats](README.md) | [Topics](../topics/README.md) | [Back to pfGuides](../README.md)
