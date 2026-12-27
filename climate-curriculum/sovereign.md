---
title: Data Sovereignty
parent: Climate Curriculum
grand_parent: Tool Guides
nav_order: 3
---

# Data Sovereignty in Climate Curriculum

The **Columbia River Climate Change Teachers Curriculum** (`climate-curriculum`) centers Indigenous Knowledge, Tribal sovereignty, and Treaty-reserved relationships in its educational content while enforcing strict local custody and zero-egress boundaries in its build and runtime.

---

## 1. Governance & Content Sovereignty

- **Tribal ownership & consent:** As stated in `README.md`, Tribal data shared through this program remains the property of the Tribe that shared it, and classroom use of any Tribe-specific material requires that Tribe's permission.
- **No fabricated or unauthorized cultural content:** Bracketed placeholders mark content that only ATNI staff or a Tribe can supply (Tribal-specific projections, place names, stories, and permissions). `CLAUDE.md` explicitly prohibits filling these placeholders or adding cultural/Tribe-specific material without that Nation's confirmation.
- **Attribution & editorial discipline:** Every factual claim, date, or statistic is tracked in `planning/VERIFY.md`, and every photo, video, or vendored library is logged with its license in `planning/MEDIA-CREDITS.md` (with photo credits left blank until rights are confirmed). Tribal Nations are treated as sovereigns and rights holders, never "stakeholders."

---

## 2. Technical Boundaries & Offline Custody

| Safeguard | Implementation in `climate-curriculum` |
| :--- | :--- |
| **Private local isolation** | `.gitignore` blocks `library/` (extracts from private archives and Drive) and `private/` (Tribe-specific drafts and event materials awaiting permission) from ever entering Git. |
| **100% offline, zero-egress static site** | `python source/build.py` inlines map vectors and teaching data into `docs/index.html` alongside vendored fonts and images (`docs/fonts/`, `docs/img/`). `tools/check.py` fails the build if any runtime network call (`fetch()`, `XMLHttpRequest`, `sendBeacon`, `WebSocket`, `EventSource`) or external CDN asset appears. |
| **Browser-only classroom state** | Student notes and interactive inputs stay strictly in browser `localStorage` (wrapped in `try/catch`). There is no backend, no analytics, and zero transmission of student or teacher data. |
| **Optional outbound links only** | Connections to external tools (such as the Dynamic Drought Module or CRITFC) exist only as plain user-clicked `<a href="..." target="_blank">` links when internet access is available. |

---

## 3. Relationship to TSDF

`climate-curriculum` operates in practice at a **T0 (Open/Public)** publication boundary while keeping unpublished and Tribe-specific material isolated in local gitignored folders (`library/`, `private/`). It does not yet implement formal [Tiered Sovereign Data Framework (TSDF)](../TieredSovereignDataFramework/README.md) manifest schemas or automated tier-propagation metadata, relying instead on `.gitignore` isolation, `CLAUDE.md` editorial rules, and the `tools/check.py` zero-network gate.

---

[Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign/) | [Climate Curriculum](README.md) | [Back to pfGuides](../README.md)
