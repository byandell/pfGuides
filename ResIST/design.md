---
title: Repository Design
parent: ResIST
grand_parent: Tool Guides
nav_order: 4
---

# ResIST: Repository Design

## Archetype & Role

**Hybrid Repository (Python Data Pipeline + Static SQLite-WASM Web Frontend)** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#4-hybrid-repository)).

`ResIST` pairs a Python package and offline build pipeline (`pyproject.toml`, `resist/`, `scripts/`) with a browser-based SQLite-WASM (FTS5) resolution search and drafting interface (`pages/`, `src/`), separating local data processing on `main` from compiled public archives on `gh-pages`.

## Annotated Folder Layout

```text
ResIST/
├── pyproject.toml             # Python package metadata and dependencies
├── resist.toml.example        # Example local configuration template
├── resist/                    # Core Python package (manifest, TSDF gates, export)
├── scripts/                   # Offline build and gh-pages export scripts
├── pages/                     # Static web frontend templates and WASM loader
├── src/                       # Supporting application source
├── assets/                    # Static web assets
├── constraints/               # Sovereignty and tier constraint definitions
├── datapool/                  # Structured data pool definitions
├── tests/                     # Automated test suite
├── start-server.bat           # Local Windows static preview helper
├── NOTICE                     # Attribution and third-party notices
└── .gitignore                 # Excludes __pycache__, .venv, and local raw data
```

## Boundary & Build-Output Design

- **Branch separation (`main` vs. `gh-pages`)**: Source code, tier constraints, and build scripts live on `main`, while checksum-verified (`db_sha256`) SQLite-WASM databases and static pages are exported offline to the `gh-pages` branch.
- **Fail-closed sovereignty boundaries**: Raw source documents remain in local gitignored folders; only T0-verified records pass export gates. See [Deploy](deploy.md), [Data Access](access.md), and [Data Sovereignty](sovereign.md).

## AI / `.agents` & Cross-Repo Fit

- Highlighted in [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#sovereignty-boundary-gates--local-only-repos) for its separate-branch archive publishing pattern.
- Coordinates across the `pfGuides` synthetic monorepo by implementing the [Tiered Sovereign Data Framework](../TieredSovereignDataFramework/README.md) and optionally calling [Policy Sentinel](../policy-sentinel/README.md) for citation lookups.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [ResIST](README.md) | [Back to pfGuides](../README.md)
