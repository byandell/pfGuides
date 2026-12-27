---
title: Design System & Accessibility
parent: Topics
nav_order: 8
---

# Design System & Accessibility Roadmap

Portfolio-wide summary of the shared ATNI Climate visual design system, accessibility verification, presenter/classroom modes, and low-connectivity device ergonomics across all nine repositories. Complements [DocumentTools: Offline-First & Accessible Static UX](https://byandell.github.io/DocumentTools/github/pages/serverless/#offline-first--accessible-static-ux), [Data Access Roadmap](access.md), and [Quality Gates & Verification](gates.md).

- [Shared ATNI Climate Design System](#shared-atni-climate-design-system)
- [UI, Accessibility & Device Matrix Across All 9 Tools](#ui-accessibility--device-matrix-across-all-9-tools)
- [Offline & Low-Connectivity UX Practices](#offline--low-connectivity-ux-practices)
- [Roadmap & Convergence Notes](#roadmap--convergence-notes)

---

## Shared ATNI Climate Design System

Across the web-facing repositories, a recognizable ATNI Climate visual and editorial identity recurs even without a shared npm UI package:

- **Typography**: `League Spartan` for display headings, paired with `Lexend` / `Lexend Deca` (or `Poppins` in `TERRA`) for high-legibility body copy and `Cascadia Code` / `Spline Sans Mono` for data and code.
- **Color & visual discipline**: High-contrast dark/light themes (ATNI Red on black in `climate-curriculum`; light/dark toggle persisted only in device-local storage in `atni-task-force`), original or rights-verified Pacific Northwest photography with metadata stripped (`TERRA`), and explicit avoidance of stock Indigenous motifs (`atni-task-force`).
- **Editorial house style**: Capitalizes Indigenous, Tribal, Tribes, Nations, Elder, Treaty, and First Foods; treats Tribes as sovereigns and rights holders (never "stakeholders"); and uses plain, readable prose (`climate-curriculum`, `atni-task-force`).

---

## UI, Accessibility & Device Matrix Across All 9 Tools

| Tool | UI Stack & View Modes | Font Hosting | Accessibility & Layout Checks | Offline / Device Ergonomics | Reference Guides |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Climate Curriculum** | Vanilla HTML/CSS/JS single-file 23-slide workshop; presenter keys (`Arrow`/`Space`, `N`, `T`, `H`) | Self-hosted subset fonts (`docs/fonts/`) | WCAG 2.2 AA, keyboard nav, `prefers-reduced-motion`, ≥44px tap targets; `tools/probe.js` (1920×1080, 1366×768, 390px) | 100% offline for school Chromebooks; tested at 4× CPU throttling with SVG/static fallbacks | [deploy](../climate-curriculum/deploy.md), [access](../climate-curriculum/access.md) |
| **Policy Sentinel** | Preact + TypeScript SPA (`?embed=1` iframe support) + PDF briefing export | Bundled assets in `docs/demo-assets/` | Automated axe WCAG check in `verify-demo-browser.mjs` against live URL | Static lookup shards reduce live network round trips | [deploy](../policy-sentinel/deploy.md), [design](../policy-sentinel/design.md) |
| **ATNI Task Force** | Vanilla HTML/CSS/JS multi-page site, interactive Explorer, printable briefing PDF, light/dark toggle | Self-hosted subset woff2 (`scripts/subset_fonts.py`, `tests/test_fonts.py`) | `node scripts/a11y_check.js`, `page_check.js`, `capture.js` | Zero external runtime fetches; device-local theme preference only | [deploy](../atni-task-force/deploy.md), [sovereign](../atni-task-force/sovereign.md) |
| **Climate Action Taskforce** | Buildless vanilla ES modules; participant & `?mode=presenter` views; printable PDF/HTML/CSV reports | Google Fonts with self-hosted `.ttf` fallbacks (`site/assets/fonts/`) | `tests/presenter-fit.mjs` (headless presenter layout verification) | Frozen same-origin JSON + locally generated QR SVGs; browser-only notes | [deploy](../climate-action-taskforce/deploy.md), [sovereign](../climate-action-taskforce/sovereign.md) |
| **Dynamic Drought Module** | TypeScript/Vite + Preact Signals + MapLibre GL JS (WebGL GPU rendering) | Bundled static assets (`dist/`) | Playwright E2E suite (8 parallel CI shards) including map interaction & accessibility checks | Viewport-sliced PMTiles & remote COGs; relative `base: './'` for iframe/subpath embedding | [deploy](../dynamic-drought-module/deploy.md), [access](../dynamic-drought-module/access.md) |
| **TERRA** | Zero-build static SPA ("Field Station" & "Dossier" views) + lazy-loaded offline CesiumJS 3D terrain | Self-hosted `League Spartan` & `Poppins` (`site/assets/fonts/`) | Iteration visual reviews (`site/iter/`) | `IntersectionObserver` lazy-load + in-browser gzip decompression for 3D terrain | [deploy](../TERRA/deploy.md), [access](../TERRA/access.md) |
| **ResIST** | Zero-build vanilla ES modules (`pages/`); dual-face UI (public static & local FastAPI `/app/`) + `.docx` export | Vendored inside `pages/` | Local preview (`serve_pages.py` & FastAPI `/app/`) | Zero-egress load; all search & drafting run in browser memory | [deploy](../ResIST/deploy.md), [access](../ResIST/access.md) |
| **Tiered Sovereign Data Framework** | Vanilla HTML5/CSS3/ES6 JS; inline SVG concentric basin diagram & 5-step decision tree | External Google Fonts (`League Spartan`, `Lexend`, `Spline Sans Mono`) | Manual review | Embedded static JS objects; inlined SVG favicon/contours | [deploy](../TieredSovereignDataFramework/deploy.md), [access](../TieredSovereignDataFramework/access.md) |
| **OCR Engine Next** *(private)* | Native Rust CLI (`ocr-cli`); `frontend/` and `crates/ocr-wasm/` reserved for future local UI | N/A | N/A (CLI diagnostics via `doctor`/`preflight`) | 100% local workstation execution | [design](../ocr-engine-next/design.md), [deploy](../ocr-engine-next/deploy.md) |

---

## Offline & Low-Connectivity UX Practices

- **Graceful zero-dependency fallbacks**: `climate-curriculum` targets school Chromebooks (4× CPU throttling, SVG fallbacks, zero CDNs), while `dynamic-drought-module` falls back from zoom-10 R2 terrain to bundled zoom-8 terrain and marks optional Worker layers `unavailable` cleanly.
- **Self-hosted subset fonts**: `atni-task-force` (`subset_fonts.py` + `test_fonts.py`), `climate-curriculum`, `TERRA`, and `ResIST` eliminate third-party font CDN requests — improving both offline reliability and visitor privacy.
- **Dual-purpose web & print/presentation delivery**: `climate-curriculum`, `climate-action-taskforce`, `atni-task-force`, and `policy-sentinel` pair interactive web views with generated PDF/DOCX briefings for offline meetings and classrooms.

---

## Roadmap & Convergence Notes

- **Self-host remaining Google Fonts**: `TieredSovereignDataFramework` (and as primary in `climate-action-taskforce`) still loads Google Fonts externally; vendoring subset `.woff2` files (using `atni-task-force`'s `subset_fonts.py` pattern) would make the entire static portfolio 100% zero-CDN.
- **Publish a lightweight ATNI design-token reference**: Documenting the shared palette, typography scale, and WCAG 2.2 AA checklist once (e.g., in `TERRA` or a shared CSS snippet) would keep new TERRA apps visually cohesive without forcing a heavyweight frontend framework.
- **Standardize automated a11y checks**: Extending `policy-sentinel`'s axe check and `climate-curriculum`'s `probe.js` viewport/tap-target checks to `TERRA` and `ResIST` would raise accessibility assurance uniformly across all public tools.

---

[Topics](README.md) | [Licensing & Provenance](provenance.md) | [Repository Design](design.md) | [Back to pfGuides](../README.md)
