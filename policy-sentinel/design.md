---
title: Repository Design
parent: Policy Sentinel
grand_parent: Tool Guides
nav_order: 4
---

# Policy Sentinel: Repository Design

## Archetype & Role

**Hybrid Repository (Static SPA + Serverless Edge Proxy)** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#4-hybrid-repository)).

`policy-sentinel` combines a Preact/TypeScript single-page application built locally to `docs/` for GitHub Pages with a read-only Cloudflare Worker (`worker/`) that proxies keyed government APIs without exposing credentials to the browser.

## Annotated Folder Layout

```text
policy-sentinel/
├── package.json               # Frontend build, lint, Vitest, and gate scripts
├── vite.config.ts             # Production SPA bundler config
├── vite.demo.config.ts        # Standalone demo build config
├── vitest.config.ts           # Unit test configuration
├── eslint.config.js           # Linting rules (paired with .prettierrc.json)
├── index.html                 # SPA entry point
├── src/                       # Preact/TypeScript frontend source
├── worker/                    # Read-only Cloudflare Worker edge proxy
├── config/                    # Host allowlists and runtime configuration
├── schemas/                   # JSON schemas for validated lookup shards
├── fixtures/                  # Deterministic test fixtures
├── demo/                      # Demo configuration and sample views
├── reference/                 # Reference specifications and notes
├── scripts/                   # Build, shard verification, and release-gate scripts
├── tests/                     # Automated test suite
└── docs/                      # Published static site output (served from main:/docs)
```

## Boundary & Build-Output Design

- **Frontend vs. edge separation**: Browser code (`src/`) and static lookup output (`docs/`) are cleanly separated from the secret-holding edge proxy (`worker/`), with `.wrangler/`, `dist/`, `.env*`, and test reports excluded in `.gitignore`.
- **Two-part deployment**: Static assets publish via `main:/docs` while the Cloudflare Worker deploys independently with strict host allowlists. See [Deploy](deploy.md), [Data Access](access.md), and [Data Sovereignty](sovereign.md).

## AI / `.agents` & Cross-Repo Fit

- Cited as the hybrid static-SPA + edge-proxy example in [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#4-hybrid-repository).
- Its read-only Cloudflare Worker also serves optional citation lookups for sibling tool [ResIST](../ResIST/README.md) and links into [TERRA](../TERRA/README.md) without requiring a shared monorepo.

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [Policy Sentinel](README.md) | [Back to pfGuides](../README.md)
