---
title: Data Sovereignty
parent: Climate Action Taskforce
grand_parent: Tool Guides
nav_order: 3
---

# Sovereign

## Prompt

Document in a concise way how this [tool] approaches data sovereignty and uses the Tiered Sovereign Data Framework.

## Response

`climate-action-taskforce` approaches data sovereignty in two complementary ways: **practicing T0-only sovereign boundaries in its own architecture** and **presenting the [Tiered Sovereign Data Framework (TSDF)](https://atniclimate.github.io/TieredSovereignDataFramework/) as an operational governance guide** for Tribal climate work.

## 1. How the Presentation Uses and Presents TSDF

The `#sovereignty` chapter ([site/chapters/tools.js](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/chapters/tools.js#L100-L130)) integrates TSDF directly into the CATF workflow as the governance counterpart to Policy Sentinel and DDM:

- **Four Tiers & Protective Default:** Redraws the concentric tier-ring diagram locally from the TSDF public site (`T0 Open` → `T1 Network` → `T2 Negotiated` → `T3 Sovereign`), emphasizing that **T3 is the protective default** for unclassified Indigenous data and that systems may only add protection—never downgrade it without designated Tribal authority.
- **Four Formal Domains + Governing Theme:** Breaks governance into four interactive disclosures—**Data** (CARE, OCAP®, tiers), **Network** (transmission infrastructure), **Digital** (service jurisdiction), and **Computational** (models and AI/ML)—with **Indigenous Data Sovereignty** framed as the overarching theme across all four (not a fifth numbered domain).
- **Operational Guardrails:** Highlights *"Sharing opens a window, not the whole house"* (rendered views and provenance-tracked derivatives rather than raw extraction) and states explicitly that **public availability does not authorize AI/ML training**.
- **Voluntary Adoption & Edition Clarity:** Links [ATNI Resolution 2026-034](https://atnitribes.org/wp-content/uploads/2026/09/20260917_26-34_TIERED%20SOVEREIGN%20DATA%20FRAMEWORK.pdf) (which authorizes v1.0 while keeping adoption voluntary per Tribe), bundles the illustrated [site/literature/tsdf-v0.9.8.pdf](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/literature/tsdf-v0.9.8.pdf) download (`CC BY-NC-SA 4.0`), cites IEEE 2890-2025 for provenance without claiming certification, and keeps TSDF's license separate from other tools' licenses.

## 2. How the Repo Enforces Data Sovereignty in Practice

| Principle | Concrete Implementation in `climate-action-taskforce` |
| :--- | :--- |
| **Strict T0 Public Scope** | Publishes only public-source metadata and derived summaries. Ingests **zero** sealed records, Traditional Ecological Knowledge (TEK), private Nation-supplied documents, or NCAI policy-vault contents (the Policy Sentinel demo in [tools.js](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/chapters/tools.js#L13-L37) uses synthetic `DEMO-01` text; `NCAI2026` is displayed only as an external demo code). |
| **Hard Publication Boundary** | [.gitignore](https://github.com/atniclimate/climate-action-taskforce/blob/main/.gitignore) excludes `work/`, `docs/discovery/`, original decks/PDFs, and local handoffs; [.github/workflows/pages.yml](https://github.com/atniclimate/climate-action-taskforce/blob/main/.github/workflows/pages.yml) deploys only `site/`; [scripts/validate_public.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/validate_public.py) checks for disallowed file types, local paths, and credential patterns. |
| **Zero Surveillance & Local-Only State** | No analytics, accounts, backend, shared submissions, or third-party QR tracking (QR SVGs in `site/assets/qr/` are generated locally). Discussion notes stay in browser `localStorage` or user-downloaded text ([site/chapters/narrative.js](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/chapters/narrative.js#L68-L70)); demo annotations stay in-tab only. |
| **Sovereign Authority & Provenance** | Every dataset and claim is qualified in [site/data/sources.json](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/data/sources.json): missingness is retained rather than fabricated, a public "no-match" never implies a Tribe lacks a plan, county EAL totals are explicitly not Tribal loss/need estimates, and state-derived regions are distinguished from Tribal/BIA/NCAI jurisdictions. |
| **Local / Federated Roadmap** | In `#development` ([tools.js](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/chapters/tools.js#L131-L149)), planned tools (e.g., Plan-assessor, TCR policy scanner, ATNI-GeoBase) are framed for local or federated operation so each Tribal institution retains control over its own systems and sharing terms. |
