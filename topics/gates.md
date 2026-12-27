---
title: Quality Gates & Verification
parent: Topics
nav_order: 6
---

# Quality Gates & Verification Roadmap

Portfolio-wide map of deterministic pre-commit hooks, local boundary scripts, CI checks, and post-deploy live audits across all nine ATNI Climate repositories. Complements [Quality Gates & Post-Deploy Verification](https://byandell.github.io/DocumentTools/github/pages/gates/) in `DocumentTools`, [Deploy Roadmap](deploy.md), and [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/).

- [Multi-Stage Verification Flow](#multi-stage-verification-flow)
- [Verification Matrix Across All 9 Tools](#verification-matrix-across-all-9-tools)
- [Recurring Gate Patterns](#recurring-gate-patterns)
- [Roadmap & Convergence Notes](#roadmap--convergence-notes)

---

## Multi-Stage Verification Flow

```mermaid
flowchart LR
  S1["1. Pre-Commit / Local Gate<br/>pre-commit · check_t1_leak.py<br/>tools/check.py · validate_public.py<br/>finish-demo-build.mjs · gates.ps1"]
  S2["2. Cloud CI Gate<br/>npm run gate · pages.yml<br/>check.yml · ci.yml sovereignty guard"]
  S3["3. Post-Deploy Live Audit<br/>verify-live.yml (SHA + Range)<br/>verify-demo-browser.mjs (axe + PDF)"]
  S4["4. Client Runtime Check<br/>Web Crypto SHA-256 shards/DB<br/>ocr-cli doctor &amp; preflight"]

  S1 --> S2 --> S3 --> S4
```

---

## Verification Matrix Across All 9 Tools

| Tool | Pre-Commit / Local Static Gate | CI Build & Boundary Gate | Browser / Live Post-Deploy Audit | Runtime Self-Check | Reference Guides |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Dynamic Drought Module** | `.githooks/`, `npm run gate` (`tsc`, Vite, size budgets, contract tests) | `deploy.yml` (`gate`, `strip:sourcemaps`), `validate.yml`, 8-shard advisory Playwright (`browser-suite.yml`) | `verify-live.yml` (checks live `DDM_BUILD_SHA`, nonce, PMTiles HTTP `Range`, smoke tests; files Issue on drift) | `source-health.yml`, `upstream-monitor.yml` | [deploy](../dynamic-drought-module/deploy.md), [design](../dynamic-drought-module/design.md) |
| **Policy Sentinel** | `finish-demo-build.mjs` (hashes, Nation-name probes, licenses, `.nojekyll`), `check-pages-files.mjs` allowlist, `scan-source-boundary.mjs`, Vitest | None (owner-authorized `docs/` PRs) | `verify-demo-browser.mjs` (`playwright-core` + `pdftotext`: request budgets, axe WCAG, PDF briefing export) | Browser `index-loader.ts` verifies `./demo-data/` SHA-256 manifest | [deploy](../policy-sentinel/deploy.md), [sovereign](../policy-sentinel/sovereign.md) |
| **ATNI Task Force** | `check_t1_leak.py` (10-word T1 shingles), `validate_public.py`, `pytest`, `page_check.js`, `number_audit.py` | `check.yml` (`pytest` on PRs), `pages.yml` (`validate_public.py` blocks deploy on failure) | `a11y_check.js`, `capture.js` (integration checkpoints) | `rebuild_all.py --check` (staleness check across plates, claims, PDF) | [deploy](../atni-task-force/deploy.md), [sovereign](../atni-task-force/sovereign.md) |
| **Climate Action Taskforce** | `validate_public.py` (extensions, paths, credentials, 575-Nation completeness), Python & Node tests | None (`pages.yml` publishes `site/` directly) | `tests/presenter-fit.mjs` (local headless layout check) | Browser `catalog.js` verifies byte length + `SHA-256` on lazy JSON shards | [deploy](../climate-action-taskforce/deploy.md), [access](../climate-action-taskforce/access.md) |
| **Climate Curriculum** | `tools/check.py` (blocks runtime network calls, external CDNs, broken media, house-style errors), `build.py --check` | None (native `main:/docs`) | `tools/probe.js` + `probe-summary.py` (Playwright viewports, tap targets, a11y) | Offline `docs/index.html` self-contained check | [deploy](../climate-curriculum/deploy.md), [access](../climate-curriculum/access.md) |
| **ResIST** | `scripts/hooks/pre-commit` (blocks `.db`/`.sqlite*` & contacts), `build_pages.py` (T0/manifest/allow-list/contact-mask gates + `netguard`) | None (deliberate manual `gh-pages` push) | Dual-face local preview (`serve_pages.py` & FastAPI `/app/`) | `pages/db.js` verifies `resolutions.db` against `db_sha256` via Web Crypto | [deploy](../ResIST/deploy.md), [sovereign](../ResIST/sovereign.md) |
| **OCR Engine Next** *(private)* | `scripts/gates.ps1`, `dependency_policy.rs`, `no_egress.rs`, `source_hygiene.rs`, `validate_local_records.py` | Read-only `ci.yml`: synthetic-fixture SHA-256 sovereignty guard first, then `cargo` build/test/`clippy`/`cargo deny check` | N/A (local native CLI) | `ocr-cli doctor` & `ocr-cli preflight` + PDFium SHA-256 manifest | [deploy](../ocr-engine-next/deploy.md), [sovereign](../ocr-engine-next/sovereign.md) |
| **TERRA** | Root `/*` `.gitignore` allowlist | `pages.yml` deploys `path: site` | Manual visual review (`site/iter/`) | None | [deploy](../TERRA/deploy.md), [design](../TERRA/design.md) |
| **Tiered Sovereign Data Framework** | Manual review (read-only archived spec) | None (native `main:/docs`) | Manual review | None | [deploy](../TieredSovereignDataFramework/deploy.md) |

---

## Recurring Gate Patterns

1. **Leak & boundary scanners**: `check_t1_leak.py` (10-word T1 shingle matching), `validate_public.py` (paths, emails, trackers, non-T0 tags), `scan-source-boundary.mjs`, `check-pages-files.mjs`, and `ocr-engine-next`'s synthetic-fixture SHA-256 CI guard.
2. **Zero-network & egress proofs**: Static AST/regex checks (`tools/check.py` in `climate-curriculum`), Python socket kill-switches (`netguard.py` in `ResIST`), and compile-time + runtime network-namespace tests (`deny.toml` + `no_egress.rs` in `ocr-engine-next`).
3. **Cryptographic integrity at rest and in browser**: `ResIST`, `climate-action-taskforce`, and `policy-sentinel` all verify static data bundles/shards in browser memory using Web Crypto `SHA-256`.
4. **Live-site proof**: `dynamic-drought-module` (`verify-live.yml`) and `policy-sentinel` (`verify-demo-browser.mjs`) treat *merging to `main`* as necessary but not sufficient — probing the deployed public URL directly.

---

## Roadmap & Convergence Notes

- **Wire existing local gates into CI where low-friction**: `climate-action-taskforce` already has `scripts/validate_public.py` and `pages.yml`; running `validate_public.py` inside `pages.yml` (mirroring `atni-task-force`) closes the gap between local checks and deployment.
- **Share a reusable `validate_public` pattern**: `atni-task-force`, `climate-action-taskforce`, `climate-curriculum`, and `policy-sentinel` each implement similar static-site boundary checks (disallowed extensions, local paths, external scripts/CDNs, credentials). Distilling common rules into a shared check template or skill reduces drift.
- **Keep post-deploy verification lightweight**: Adding a minimal HTTP/SHA smoke check for `TERRA` and `atni-task-force` would catch broken Pages deploys without requiring full Playwright suites.

---

[Topics](README.md) | [AI & Execution Harnesses](harness.md) | [Licensing & Provenance](provenance.md) | [Back to pfGuides](../README.md)
