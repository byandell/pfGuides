---
title: Just-the-Docs Refactor Plan
parent: Chats
nav_order: 1
---

# Refactor Plan: `pfGuides` with Just-the-Docs

Record of `pfGuides`-specific decisions and structure for publishing a searchable **Just-the-Docs** site at `https://byandell.github.io/pfGuides/`, while keeping every folder readable directly on GitHub.

For the repeatable Just-the-Docs refactoring workflow (frontmatter conventions, `defaults: layout: default` for Jekyll 4, 3-level hierarchy rules, and link/H1/build validation), see the **`refactor-docs`** skill
([`.agents/skills/refactor-docs/SKILL.md`](https://github.com/byandell/DocumentTools/blob/main/.agents/skills/refactor-docs/SKILL.md)
in
[DocumentTools Companion Skills](https://byandell.github.io/DocumentTools/AI/skills_companion.html),
along with companion guides
[Refactor Documentation & Navigation](https://byandell.github.io/DocumentTools/prompts/refactor.html)
and
[Configure Just-the-Docs](https://byandell.github.io/DocumentTools/prompts/justthedocs.html).

## Approved Decisions

- **Deployment**: GitHub Actions (`.github/workflows/pages.yml` + `Gemfile` with Jekyll `~> 4.3` and `just-the-docs` `~> 0.10.1`), with `defaults: layout: default` in `_config.yml`.
- **Root & links**: Keep [README.md](../README.md) as the homepage via `jekyll-readme-index` and preserve relative `.md` links via `jekyll-relative-links`.
- **Theme & rendering**: `light` color scheme, search/anchors/back-to-top enabled, native Mermaid (`10.9.1`) for the 12 existing `mermaid` diagrams, and `video/transcripts/` excluded from site output.
- **Plan archive**: Preserved in `chats/` with [chats/README.md](README.md).

## Initial Baseline (Pre-Refactor)

- **40 Markdown files** across 10 folders plus root [README.md](../README.md), with **0** YAML frontmatter blocks, **12** `mermaid` diagrams, **95** relative `.md` links, and **10** bare directory links.
- [`.gitignore`](../.gitignore) already ignored `_site/`, `.jekyll-cache/`, `Gemfile.lock`, and `video/transcripts/*.{vtt,txt}`.

## Navigation Hierarchy

```text
Home (README.md, nav_order: 1)
├── Tool Guides (tools.md, nav_order: 2)
│   ├── TERRA (TERRA/README.md)
│   │   ├── Deploy (nav_order: 1)
│   │   ├── Data Access (nav_order: 2)
│   │   └── Data Sovereignty (nav_order: 3)
│   ├── Dynamic Drought Module (dynamic-drought-module/README.md)
│   ├── Policy Sentinel (policy-sentinel/README.md)
│   ├── ResIST (ResIST/README.md)
│   ├── Tiered Sovereign Data Framework (TieredSovereignDataFramework/README.md)
│   ├── ATNI Task Force (atni-task-force/README.md)
│   ├── Climate Action Taskforce (climate-action-taskforce/README.md)
│   ├── Climate Curriculum (climate-curriculum/README.md)
│   └── OCR Engine Next (ocr-engine-next/README.md)
├── Videos (video/README.md, nav_order: 3)
│   ├── Part I: Definitions & Talent Foundation (nav_order: 1)
│   ├── Part II: What Works for Indian Country (nav_order: 2)
│   ├── Part III: Paths Forward & Potential Resources (nav_order: 3)
│   └── AIHEC Series Notes (nav_order: 4)
└── Chats (chats/README.md, nav_order: 4)
    └── Just-the-Docs Refactor Plan (nav_order: 1)
```

## Repo-Specific Fixes

- Added trailing slashes to bare directory links in [README.md](../README.md) (e.g., `dynamic-drought-module/`).
- Fixed stale relative link in `video/aihec.md` pointing to the moved `video.md`.
- Replaced unnecessary `\$` escapes in `video/` with plain `$` for Kramdown rendering.

## Publishing (Manual)

1. Review changes and commit/push manually.
2. In GitHub **Settings → Pages → Build and deployment**, set **Source** to **GitHub Actions**.

---

[Back to Chats](README.md) | [Back to pfGuides](../README.md)
