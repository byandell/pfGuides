---
title: Repository Design
parent: ATNI Task Force
grand_parent: Tool Guides
nav_order: 4
---

# ATNI Task Force: Repository Design

## Archetype & Role

**Hybrid Repository (Local Python Harvesting & Leak Gates + Isolated Static Site)** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#4-hybrid-repository)).

`atni-task-force` separates local data harvesting and automated Tier-1 leak verification (`scripts/`, `tests/`, `package.json`) from a gated, static GitHub Pages output directory (`site/`).

## Annotated Folder Layout

```text
atni-task-force/
├── README.md                  # Repository overview
├── DATA-TIERS.md              # Explicit T0/T1 data-tier policy
├── CLAUDE.md                  # Repo-specific AI agent instructions & guardrails
├── package.json               # Node/Playwright test and verification scripts
├── scripts/                   # Local Python harvesting and T1 leak-gate scripts
├── docs/                      # Supporting documentation
├── tests/                     # Automated browser and boundary tests
├── site/                      # Isolated static publish root (deployed to Pages)
├── .gitignore                 # Blocks /planning-T1/, /files-unsorted/, /work/
└── .github/workflows/
    ├── check.yml              # Automated boundary and validation checks
    └── pages.yml              # Gated GitHub Pages deployment for site/
```

## Boundary & Build-Output Design

- **Explicit T1 exclusion**: `.gitignore` blocks `/planning-T1/`, `/files-unsorted/`, and `/work/` so sensitive Tier-1 network material never enters the public repository.
- **Two-workflow gating**: `check.yml` enforces automated leak and schema checks alongside `pages.yml` publishing only `site/`. See [Deploy](deploy.md), [Data Access](access.md), and [Data Sovereignty](sovereign.md).

## AI / `.agents` & Cross-Repo Fit

- Ships a dedicated `CLAUDE.md` and `DATA-TIERS.md` at the repo root so AI coding agents immediately respect T0/T1 release boundaries.
- Cited in [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#sovereignty-boundary-gates--local-only-repos) as a reference example of automated leak-gate and isolated-root repository design.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [ATNI Task Force](README.md) | [Back to pfGuides](../README.md)
