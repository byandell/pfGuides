---
title: Repository Design
parent: Climate Curriculum
grand_parent: Tool Guides
nav_order: 3
---

# Climate Change Curriculum: Repository Design

## Archetype & Role

**Hybrid Repository (Offline Python Generator + Self-Contained Static Workshop Site)** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#4-hybrid-repository)).

`climate-curriculum` uses local Python generator and quality-gate scripts (`tools/`, `curriculum/`, `source/`) to assemble a completely offline-capable workshop site in `docs/`, published natively via `main:/docs` with zero runtime network dependencies.

## Annotated Folder Layout

```text
climate-curriculum/
├── README.md                  # Repository overview
├── CLAUDE.md                  # Repo-specific AI agent instructions
├── .claude/                   # Shared Claude Code configuration (local settings ignored)
├── curriculum/                # Structured workshop curriculum content
├── source/                    # Curated public source assets and templates
├── tools/                     # Local Python generator and deterministic quality gates
├── planning/                  # Public curriculum planning notes
├── docs/                      # Self-contained offline static site (served via main:/docs)
└── .gitignore                 # Excludes library/, private/, and local agent state
```

## Boundary & Build-Output Design

- **Private source isolation**: `.gitignore` explicitly blocks `library/` (extracts from private archives and Drive) and `private/` (tribe-specific drafts and event materials awaiting permission) from ever entering Git.
- **Offline-first static output**: Assets and maps are inlined at build time into `docs/`, avoiding external CDN dependencies and requiring no GitHub Actions workflow. See [Deploy](deploy.md) and [Data Access](access.md).

## AI / `.agents` & Cross-Repo Fit

- Uses `CLAUDE.md` and `.claude/` (with `.claude/settings.local.json` gitignored) to encode curriculum build rules and private-folder boundaries for AI assistants.
- Cited in [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#sovereignty-boundary-gates--local-only-repos) for its deterministic quality gates and offline-first static packaging.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [Climate Curriculum](README.md) | [Back to pfGuides](../README.md)
