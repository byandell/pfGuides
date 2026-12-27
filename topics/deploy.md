---
title: Deploy
parent: Topics
nav_order: 2
---

# Deployment Roadmap

Portfolio-wide comparison of build toolchains, GitHub Pages targets, edge workers, and release gates across all nine ATNI Climate tools, synthesized from `<tool>/deploy.md`. For Node/npm/Vite fundamentals and generalized pattern walkthroughs, see [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/) and the [Serverless Slide Deck](https://byandell.github.io/DocumentTools/quarto/serverless.html).

- [Deployment Spectrum Across All 9 Tools](#deployment-spectrum-across-all-9-tools)
- [Release Gates & Verification Comparison](#release-gates--verification-comparison)
- [Roadmap & Operational Notes](#roadmap--operational-notes)

---

## Deployment Spectrum Across All 9 Tools

```mermaid
flowchart LR
  L["Local Binary<br/>ocr-engine-next<br/>(cargo build, no web)"]
  Z["Zero-Build Static<br/>TSDF (docs/)<br/>TERRA (site/)"]
  P["Local Python Build<br/>climate-curriculum (docs/)<br/>ResIST (gh-pages)<br/>atni-task-force &amp; CATF (site/)"]
  C["Cloud CI Bundler<br/>dynamic-drought-module<br/>(Vite -&gt; dist/ + verify-live)"]
  E["Hybrid Edge Proxy<br/>policy-sentinel<br/>(Vite -&gt; docs/ + CF Worker)"]

  L --- Z --- P --- C --- E
```

| Tool | Build Toolchain & Where It Runs | Publish Target & Mechanism | `.nojekyll` | Edge / External Runtime | Guide |
| :--- | :--- | :--- | :---: | :--- | :--- |
| **OCR Engine Next** *(private)* | Rust `cargo` + PowerShell 7 (local) | **None** — local CLI (`ocr-cli`) | N/A | None (read-only CI only) | [deploy](../ocr-engine-next/deploy.md) |
| **Tiered Sovereign Data Framework** | None (vanilla HTML/CSS/JS) | Native `main:/docs` | No | None | [deploy](../TieredSovereignDataFramework/deploy.md) |
| **TERRA** | None (vanilla HTML/CSS/JS + offline CesiumJS) | Actions `pages.yml` (`path: site`) | `site/.nojekyll` | Opt-in lazy iframe to Policy Sentinel | [deploy](../TERRA/deploy.md) |
| **Climate Curriculum** | Local Python (`build.py`, `print_pdf.py`, `handout.py`) | Native `main:/docs` | `docs/.nojekyll` | None (100% offline) | [deploy](../climate-curriculum/deploy.md) |
| **ResIST** | Local Python (`build_pages.py`, offline `netguard`) | Manual push of `exchange/pages/` → `gh-pages` | Generated at root | Opt-in Policy Sentinel CF Worker | [deploy](../ResIST/deploy.md) |
| **ATNI Task Force** | Local Python (`rebuild_all.py`) | Actions `pages.yml` (`path: site`) | `site/.nojekyll` | None | [deploy](../atni-task-force/deploy.md) |
| **Climate Action Taskforce** | Local Python (`prepare_*.py`, `build_reports.py`) | Actions `pages.yml` (`path: site`) | `site/.nojekyll` | None | [deploy](../climate-action-taskforce/deploy.md) |
| **Dynamic Drought Module** | Cloud CI Node 24 / `npm` / `tsc` / Vite (`deploy.yml`) | Ephemeral `dist/` via `actions/deploy-pages` (OIDC) | N/A (artifact) | 2 narrow CF Workers (`proxy`, `terrain` R2) | [deploy](../dynamic-drought-module/deploy.md) |
| **Policy Sentinel** | Local Vite (`demo:build`) + Wrangler | Native `main:/docs` + Cloudflare Worker | `docs/.nojekyll` | Read-only CF Worker (`api.data.gov` & official hosts) | [deploy](../policy-sentinel/deploy.md) |

---

## Release Gates & Verification Comparison

A defining strength of the ATNI Climate portfolio is pairing static delivery with deterministic verification gates — though where those gates run varies by repo:

| Verification Stage | Where Implemented | Concrete Checks |
| :--- | :--- | :--- |
| **Pre-commit / Local static gate** | `ResIST`, `climate-curriculum`, `atni-task-force`, `climate-action-taskforce`, `policy-sentinel` | `pre-commit` (blocks `.db`/contacts), `tools/check.py` (zero-network), `check_t1_leak.py` (10-word T1 shingles), `validate_public.py`, `finish-demo-build.mjs` & `check-pages-files.mjs` allowlist |
| **CI build / boundary gate** | `atni-task-force`, `dynamic-drought-module`, `ocr-engine-next` | `pages.yml` runs `validate_public.py` before upload; `deploy.yml` runs `npm run gate` & `strip:sourcemaps`; `ci.yml` runs synthetic-fixture sovereignty guard & `cargo deny check` |
| **Post-deploy live proof** | `dynamic-drought-module` (CI), `policy-sentinel` (local script) | `verify-live.yml` checks live build SHA/nonce + PMTiles HTTP `Range` requests; `verify-demo-browser.mjs` audits live URL with Playwright + axe WCAG + PDF export |
| **Local runtime health checks** | `ResIST`, `ocr-engine-next` | Dual-face preview (`serve_pages.py` & FastAPI `/app/`) + browser `db_sha256` check; `ocr-cli doctor` & `ocr-cli preflight` |

---

## Roadmap & Operational Notes

- **CI-wire local gates where appropriate**: `climate-action-taskforce` already has `scripts/validate_public.py` and `pages.yml`, but currently runs validation locally rather than inside `pages.yml` (unlike `atni-task-force`). Wiring it into `pages.yml` would provide an automatic CI safety net.
- **Standardize `actions/deploy-pages` versions**: Workflow versions currently span `upload-pages-artifact@v3`/`deploy-pages@v4` (`climate-action-taskforce`) to `@v5` (`TERRA`, `atni-task-force`); keeping them aligned simplifies maintenance.
- **Preserve deliberate manual gates**: `ResIST`'s manual `gh-pages` push and `policy-sentinel`'s owner-authorized `docs/` PRs are intentional human-in-the-loop release checkpoints — not missing automation.
- **Keep `.nojekyll` universal**: Every tracked static root (`docs/`, `site/`, `gh-pages`) except `TieredSovereignDataFramework` already ships `.nojekyll`; adding one to any new static root prevents Jekyll from silently dropping underscore paths.

---

[Topics](README.md) | [Repository Design](design.md) | [Data Access](access.md) | [Back to pfGuides](../README.md)
