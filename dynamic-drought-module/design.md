---
title: Repository Design
parent: Dynamic Drought Module
grand_parent: Tool Guides
nav_order: 4
---

# Dynamic Drought Module: Repository Design

## Archetype & Role

**Language-Specific App / Hybrid Serverless Web App** (see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#2-language-specific-package-or-app-repository)).

`dynamic-drought-module` is a full-featured TypeScript/Vite + MapLibre GL JS browser application paired with narrow Cloudflare Workers (`workers/`) for CORS handling and large terrain archive streaming.

## Annotated Folder Layout

```text
dynamic-drought-module/
├── package.json               # Build, lint, test, and gate scripts (pinned via .nvmrc)
├── vite.config.ts             # Production bundler config (relative base for Pages/iframes)
├── biome.jsonc                # Linting and formatting rules
├── playwright*.config.ts      # Pure, smoke, and full browser test configurations
├── index.html                 # Application entry point
├── src/                       # TypeScript application source
├── public/                    # Static assets copied verbatim into build
├── workers/                   # Narrow Cloudflare Worker proxies
├── schema/                    # Data and snapshot schemas
├── scripts/                   # Snapshot refresh and validation scripts
├── tests/                     # Unit and Playwright E2E test suites
├── docs/                      # Architecture and developer docs
├── .githooks/                 # Local pre-commit/pre-push guardrails
├── llms.txt                   # Machine-readable repository summary for AI agents
├── DEVELOPER.md               # Local setup and workflow guide
├── CITATION.cff               # Software citation metadata
└── .github/workflows/         # 7 CI/CD workflows (deploy, validate, verify-live, refresh-snapshots, etc.)
```

## Boundary & Build-Output Design

- **Ephemeral build artifacts**: Production bundles (`dist/`) are built in CI by `.github/workflows/deploy.yml` and published directly to GitHub Pages, keeping compiled output out of `main`.
- **Secrets & private paths**: `.gitignore` blocks `.env*` (allowing `.env.example`), `.dev.vars`, `/secrets/`, and `/private/`.
- **Automated verification**: Dedicated workflows (`validate.yml`, `browser-suite.yml`, `verify-live.yml`, `source-health.yml`, `upstream-monitor.yml`) separate build validation from post-deploy live checks. See [Deploy](deploy.md), [Data Access](access.md), and [Data Sovereignty](sovereign.md).

## AI / `.agents` & Cross-Repo Fit

- Includes `llms.txt` and `DEVELOPER.md` so AI coding agents and contributors can quickly discover scripts, schemas, and test suites without scanning the entire codebase.
- Referenced as the canonical Node/Vite serverless app example in [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html#2-language-specific-package-or-app-repository) and integrated as a component app under [TERRA](../TERRA/README.md).

---

[Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design.html) | [Dynamic Drought Module](README.md) | [Back to pfGuides](../README.md)
