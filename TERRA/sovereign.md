---
title: Data Sovereignty
parent: TERRA
grand_parent: Tool Guides
nav_order: 3
---

# Data Sovereignty and TSDF in TERRA

This document summarizes how the `TERRA` repository approaches Indigenous data sovereignty in its own static site and how it represents the **Tiered Sovereign Data Framework (TSDF)** across the nine-application ATNI TERRA portfolio.

---

## 1. Sovereignty Practices in This Repository

`TERRA` is a public static showcase (`site/`), not a centralized data repository or production runtime. It enforces sovereignty boundaries through four concrete practices:

- **Public-Only Content & No Tribal Custody:** The repository contains no Tribal or restricted data. All portfolio status records are dated public summaries embedded as static JSON (`#deck-data` in `site/index.html`), and all 3D map layers in `site/assets/geobase3d/` are pre-baked public baseline datasets (USGS 3DEP terrain, USDA NAIP imagery, NREL WIND Toolkit, ESA WorldCover 2021, and NOAA ETOPO1 contours).
- **Strict Git Allowlist & Isolated Deployment:** `.gitignore` uses a root allowlist (`/*` ignored except `.gitignore`, `site/`, `.github/`, `README.md`, and `LICENSE*`), ensuring local planning documents, prompts, scratch files, and raw photo sources (`assets/pnw-source`) are never tracked. `.github/workflows/pages.yml` publishes only `site/` to GitHub Pages.
- **Zero-Telemetry, Static-First Delivery:** The site has no backend, no analytics, and makes no external API calls on load. GeoBase 3D runs a locally bundled CesiumJS runtime (`site/assets/geobase3d/cesium/`) lazy-loaded via `IntersectionObserver`. The sole external embed (Policy Sentinel at `https://atniclimate.github.io/policy-sentinel/?embed=1`) is strictly opt-in (`data-load`) and loads only on explicit user click.
- **Photograph Metadata & Place Hygiene:** Per `README.md`, all published photographs in `site/assets/photos/` have their metadata stripped, are not identified by place, and do not stand for any particular Nation.

---

## 2. The Tiered Sovereign Data Framework (TSDF)

Console 06 (`Sovereignty — The Nation Decides` in `site/index.html`) presents the portfolio's target governance architecture using **TSDF v0.9.8** (pre-release, revised 07/14/2026; v1.0 requires ATNI resolution). See the [TSDF Overview](https://atniclimate.github.io/TieredSovereignDataFramework/#overview).

### Four Nested Boundaries

| Tier | Name | Boundary & Access Rule |
| :--- | :--- | :--- |
| **T0** | **Open/Public Access** | Released by an authorized source; for Indigenous-governed information, release is an affirmative sovereign act, never presumed. Public federal and state sources are recorded here with their own conditions. |
| **T1** | **Community Network Access** | Shared among a trusted Indigenous network as **views, not copies** — a view may travel while the underlying data stays. |
| **T2** | **Negotiated Partner Access** | Named partners under a documented agreement with free, prior, and informed consent (FPIC) that remains revocable, with benefits named in the agreement. Raw transfer is permitted only when explicitly authorized and documented. |
| **T3** | **Sovereign Restricted** | Never leaves community systems under the Nation's own protocols. Requests stop here by the Nation's choice — withholding is itself sovereignty. |

### Three Governing Rules

1. **Restrictive Default on Bulk Ingestion:** Automated bulk ingestion of material without an established classification defaults to **T3 (Sovereign Restricted)** pending review; documented public sources are recorded **T0**; human-directed entry remains recorded as unknown.
2. **Authorized Outward Movement:** Moving data outward across a tier boundary requires a documented decision by the Nation's authorized representatives.
3. **Most-Restrictive Inheritance:** Any derivative output inherits the tier of its most restrictive known input.

### Four Portfolio Design Principles

1. **Bring Your Own Data:** Tribal Nations retain exclusive custody of their data; TERRA delivers analytical engines and shared baseline layers, never a centralized repository.
2. **Opening Code, Protecting Deploys:** Core frameworks are built for peer review, while Tribe-specific instances operate in isolated environments governed by the Nation.
3. **Stewarded Release, Not Open Resale:** Releases are held under ATNI stewardship for member Tribes, with license terms under review and consent governed through ATNI.
4. **Once It Works, It Keeps Working:** Standardized practices, automated pipelines, and documentation keep systems operational beyond any single person or funding cycle.

---

## 3. Current Status: Design Standard, Not a Compliance Claim

`TERRA` explicitly distinguishes between target governance architecture and current implementation:

- **No application applies TSDF in full today.** Console 06 marks TSDF as a design goal rather than a compliance claim, and System Console 02 renders the TSDF boundary and shared services as dotted (projected, not built).
- **Current portfolio data posture:** Two applications (`Dynamic Drought Module` and the `Policy Sentinel` working demo) are publicly available on live public federal sources; the other seven are development or demonstration builds using public sources, sample data, or fictional data, with zero production data flows between applications.
- **Observed partial control:** In GeoBase's private development build, attaching a Tribal-context package denies opportunity export and engages a one-way network latch (recorded 08/11/2026, reconfirmed 09/30/2026); remaining controls (including default T3 classification) are designed but not yet enforced.
- **Projected milestone:** Cross-portfolio **TSDF Review** and shared **Schemas and Contracts** are projected for mid-December 2026 alongside the `0.9.x` release candidates, under ATNI-held infrastructure and accounts (Program Objectives 01 and 04).
