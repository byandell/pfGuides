---
title: Topics Roadmap Plan
parent: Chats
nav_order: 2
---

# Plan: `pfGuides/topics/` Cross-Tool Topic Roadmaps

Record of approved decisions and structure for adding the `topics/` folder in `pfGuides` to synthesize `<tool>/<topic>.md` guides across all nine ATNI Climate repositories while complementing the generalized reference pages in [DocumentTools](https://byandell.github.io/DocumentTools/).

## Approved Decisions

- **Sidebar placement & order**: Added **Topics** (`topics/README.md`) as a top-level Just-the-Docs section (`nav_order: 3`), shifting **Videos** to `nav_order: 4` and **Chats** to `nav_order: 5`.
- **Lifecycle topic order**: Ordered the four child topic pages as [Repository Design](../topics/design.md) (`1`) → [Deploy](../topics/deploy.md) (`2`) → [Data Access](../topics/access.md) (`3`) → [Data Sovereignty](../topics/sovereign.md) (`4`), matching `README.md`, `AGENTS.md`, and `DocumentTools`.
- **Complete 9 × 4 coverage**: Created the two missing per-tool sovereignty guides—[TieredSovereignDataFramework/sovereign.md](../TieredSovereignDataFramework/sovereign.md) and [climate-curriculum/sovereign.md](../climate-curriculum/sovereign.md)—and updated their hub `README.md` and `design.md` (`nav_order: 4`) so all 9 tools have uniform 4-topic coverage.
- **Complementarity with `DocumentTools`**: Each `topics/<topic>.md` opens with a direct pointer to its generalized `DocumentTools` companion(s) instead of repeating fundamentals, focusing on 9-repo comparison matrices, cross-tool integration flows, concrete scripts/gates, and portfolio roadmap gaps.
- **Plan archive**: Recorded here in `chats/topics-roadmap-plan.md` alongside [Just-the-Docs Refactor Plan](just-the-docs-plan.md).

## Updated Navigation Hierarchy

```text
Home (README.md, nav_order: 1)
├── Tool Guides (tools.md, nav_order: 2)
│   └── <9 tools> → Deploy (1), Data Access (2), Data Sovereignty (3), Repository Design (4)
├── Topics (topics/README.md, nav_order: 3)
│   ├── Repository Design (topics/design.md, nav_order: 1)
│   ├── Deploy (topics/deploy.md, nav_order: 2)
│   ├── Data Access (topics/access.md, nav_order: 3)
│   └── Data Sovereignty (topics/sovereign.md, nav_order: 4)
├── Videos (video/README.md, nav_order: 4)
└── Chats (chats/README.md, nav_order: 5)
    ├── Just-the-Docs Refactor Plan (nav_order: 1)
    └── Topics Roadmap Plan (nav_order: 2)
```

---

[Back to Chats](README.md) | [Topics](../topics/README.md) | [Back to pfGuides](../README.md)
