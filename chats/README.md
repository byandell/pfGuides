---
title: Chats
nav_order: 5
has_children: true
---

# Chats & Planning Notes

Architecture Decision Records (ADRs) and planning notes documenting how `pfGuides` is structured, navigated, and synchronized with [DocumentTools](https://byandell.github.io/DocumentTools/).

| Plan | Scope | Key Outcome | Status |
| :--- | :--- | :--- | :--- |
| **[Just-the-Docs Refactor Plan](just-the-docs-plan.md)** | Site infrastructure & Jekyll 4 | Migrated `pfGuides` to Just-the-Docs on GitHub Actions with `README.md` root, Mermaid, and 3-level tool hierarchy | Implemented |
| **[Topics Roadmap Plan](topics-roadmap-plan.md)** | Core `topics/` & 9 × 4 coverage | Added `topics/{design,deploy,access,sovereign}.md` (`nav_order: 3`) and completed missing `sovereign.md` guides for `TSDF` and `climate-curriculum` | Implemented |
| **[Topics Expansion Plan](topics-expansion.md)** | Cross-cutting topics & `DocumentTools` | Added `topics/{harness,gates,provenance,ui}.md`, 4 selective `<tool>/harness.md` guides, and 4 companion updates in `DocumentTools` | Implemented |

*Conventions: Keep `chats/` lightweight—record only durable architectural decisions and cross-repo milestones, rather than raw session transcripts.*

---

[Back to pfGuides](../README.md)
