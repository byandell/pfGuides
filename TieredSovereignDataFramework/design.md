---
title: Repository Design
parent: Tiered Sovereign Data Framework
grand_parent: Tool Guides
nav_order: 3
---

# Tiered Sovereign Data Framework: Repository Design

## Archetype & Role

**Documentation / Zero-Build Static Specification Repository** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#3-documentation-repository)).

`TieredSovereignDataFramework` (TSDF) is a minimal, buildless repository housing both the formal governance specification (`standard/`, `literature/`) and an interactive static site served directly from `main:/docs` with no bundler, package manager, or CI pipeline required.

## Annotated Folder Layout

```text
TieredSovereignDataFramework/
├── README.md                  # Framework overview and links
├── CHANGELOG.md               # Versioned specification history
├── CITATION.cff               # Academic/software citation metadata
├── LICENSE                    # Repository license
├── docs/                      # Self-contained interactive site (served via main:/docs)
├── standard/                  # Formal TSDF tier definitions and specification docs
└── literature/                # Supporting reference literature
```

## Boundary & Build-Output Design

- **Zero build artifacts**: Because `docs/` is authored directly in vanilla HTML/CSS/JS with embedded static data structures, there is no `node_modules/`, `dist/`, or GitHub Actions workflow to maintain.
- **Direct provenance**: `CHANGELOG.md` and `CITATION.cff` at the root treat the framework as a citable standard rather than an ephemeral web app. See [Deploy](deploy.md) and [Data Access](access.md).

## AI / `.agents` & Cross-Repo Fit

- Acts as the shared **governance standard** across the entire ATNI Climate synthetic monorepo—referenced and enforced by `TERRA`, `ResIST`, `atni-task-force`, `climate-action-taskforce`, `policy-sentinel`, `dynamic-drought-module`, and `ocr-engine-next` without coupling their Git histories.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [Tiered Sovereign Data Framework](README.md) | [Back to pfGuides](../README.md)
