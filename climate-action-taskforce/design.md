---
title: Repository Design
parent: Climate Action Taskforce
grand_parent: Tool Guides
nav_order: 4
---

# Climate Action Task Force: Repository Design

## Archetype & Role

**Hybrid Repository (Offline Python Data/Report Pipeline + Buildless Static Presentation)** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#4-hybrid-repository)).

`climate-action-taskforce` pairs offline Python data/report generation and validation (`scripts/`, `data/`, `tests/`) with a buildless static web presentation deployed from an isolated `site/` root.

## Annotated Folder Layout

```text
climate-action-taskforce/
├── README.md                  # Repository overview
├── AGENTS.md                  # Repo-specific AI agent instructions & verification rules
├── data/                      # Authoring-time datasets and frozen JSON sources
├── docs/                      # Supporting documentation
├── literature/                # Reference literature
├── scripts/                   # Offline Python generation & validate_public.py gate
├── tests/                     # Automated validation tests
├── site/                      # Isolated static publish root (with site/literature/)
├── .gitignore                 # Keeps /work/, /.local/, and source .pptx local
└── .github/workflows/
    └── pages.yml              # GitHub Pages deployment for site/
```

## Boundary & Build-Output Design

- **Local source vs. intentional publish**: `.gitignore` keeps `/work/`, `/.local/`, `/.cache/`, and original working decks (`/CATF_strategic plan.pptx`) local, while publishing only intentionally curated copies inside `site/` and `site/literature/`.
- **Pre-publish validation**: Local boundary scripts (`scripts/validate_public.py`) verify T0 public scope and SHA-256 shard integrity before `pages.yml` deploys `site/`. See [Deploy](deploy.md), [Data Access](access.md), and [Data Sovereignty](sovereign.md).

## AI / `.agents` & Cross-Repo Fit

- Includes a root `AGENTS.md` defining repository conventions and boundary checks for AI coding agents.
- Featured in [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#sovereignty-boundary-gates--local-only-repos) for its isolated `site/` root and intentional publication boundary.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [Climate Action Taskforce](README.md) | [Back to pfGuides](../README.md)
