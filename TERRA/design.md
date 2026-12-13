---
title: Repository Design
parent: TERRA
grand_parent: Tool Guides
nav_order: 4
---

# TERRA: Repository Design

## Archetype & Role

**Zero-Build Static / Documentation Portfolio Hub** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#deployment-design-by-archetype)).

`TERRA` does not house the source code of its nine component tools; instead, it serves as a lightweight static showcase ("command deck") tracking portfolio status, milestones, and embedded previews across the ATNI Climate ecosystem.

## Annotated Folder Layout

```text
TERRA/
├── README.md                  # Portfolio overview
├── LICENSE                    # Repository license
├── .gitignore                 # Root allowlist: ignores everything except published root
├── .github/workflows/
│   └── pages.yml              # GitHub Actions Pages deployment for site/
└── site/                      # Isolated zero-build static publish root (with .nojekyll)
```

## Boundary & Build-Output Design

- **Root `.gitignore` allowlist**: Starts with `/*` and explicitly re-allows only `/.gitignore`, `/site/`, `/.github/`, `/README.md`, and `/LICENSE*`. All local planning notes, prompts, agent configs, and source assets stay local and never enter Git.
- **Isolated publish root**: Only `site/` is uploaded to GitHub Pages via `.github/workflows/pages.yml`, keeping deployment decoupled from local working directories. See [Deploy](deploy.md) and [Data Sovereignty](sovereign.md) for pipeline and origin-isolation details.

## AI / `.agents` & Cross-Repo Fit

- Because `/*` excludes local agent configs from Git, agent instructions remain workspace-local while `TERRA` functions as the visual umbrella over independent sibling repositories (`dynamic-drought-module`, `policy-sentinel`, `ResIST`, `CAST`, etc.) in a **lightweight synthetic monorepo** pattern.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [TERRA](README.md) | [Back to pfGuides](../README.md)
