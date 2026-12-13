---
title: Repository Design
parent: OCR Engine Next
grand_parent: Tool Guides
nav_order: 4
---

# OCR Engine Next: Repository Design

## Archetype & Role

**Language-Specific Native Workspace (Local-Only Rust Multi-Crate Engine)** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#2-language-specific-package-or-app-repository)).

`ocr-engine-next` is a private, source-available, strictly offline native Rust workspace (`Cargo.toml` + `crates/`) built so sensitive Tribal-government documents never leave the local workstation. There is no GitHub Pages site or public web deployment.

## Annotated Folder Layout

```text
ocr-engine-next/
├── Cargo.toml                 # Rust workspace manifest (pinned via Cargo.lock)
├── clippy.toml                # Rust linter configuration
├── deny.toml                  # cargo-deny crate & license/egress policy
├── crates/                    # Modular Rust workspace crates
├── frontend/                  # Local workstation UI assets
├── config/                    # Engine runtime configuration
├── models/                    # Local model metadata / loader hooks
├── evaluation/                # Offline OCR accuracy evaluation harnesses
├── provenance/                # Document provenance & audit metadata
├── testdata/                  # Synthetic-only committed fixtures (testdata/local/ ignored)
├── scripts/                   # Local setup, binary fetch, and verification scripts
├── docs/                      # Architecture and operator docs
├── reference/                 # Technical references
├── DEVELOPER.md               # Local build and test instructions (plus CONTRIBUTING.md, SECURITY.md)
├── .gitignore                 # Excludes /target/, /bin/, /parity/, /testdata/local/
└── .github/workflows/
    └── ci.yml                 # Read-only CI (build, cargo-deny, no-egress & sovereignty guards)
```

## Boundary & Build-Output Design

- **Strict local custody**: `.gitignore` blocks `/target/`, `/bin/` (locally fetched runtime binaries like `pdfium.dll`), `/parity/` (artifacts derived from real document corpora), and `/testdata/local/`. Only synthetic fixtures belong in committed `testdata/`.
- **Compile-time & read-only CI enforcement**: `deny.toml` and `.github/workflows/ci.yml` (`permissions: contents: read`) enforce no-egress crate bans and license/sovereignty checks without ever publishing artifacts externally. See [Deploy](deploy.md), [Data Access](access.md), and [Data Sovereignty](sovereign.md).

## AI / `.agents` & Cross-Repo Fit

- Cited in [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#sovereignty-boundary-gates--local-only-repos) as the canonical **local-only native repository** contrast to web-deployed tools.
- Demonstrates why a **synthetic monorepo** beats a single shared monorepo: `ocr-engine-next` stays private with strict offline custody while `pfGuides` documents its architectural patterns alongside public ATNI Climate repos.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [OCR Engine Next](README.md) | [Back to pfGuides](../README.md)
