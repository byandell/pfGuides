---
title: Data Sovereignty
parent: Tiered Sovereign Data Framework
grand_parent: Tool Guides
nav_order: 3
---

# Data Sovereignty & the TSDF Standard

Unlike the other ATNI Climate repositories that *implement* data sovereignty inside a web application or local pipeline, `TieredSovereignDataFramework` **defines the governance standard itself** — **Part 1: The Indigenous Data Sovereignty Standard** (v0.9.8, authored by Patrick A. Freeland, Affiliated Tribes of Northwest Indians, archived read-only).

---

## 1. Core Standard Architecture

The repository operationalizes Indigenous Data Sovereignty (CARE Principles, OCAP®, UNDRIP Articles 19/23/31, IEEE 2890-2025 provenance, and Local Contexts TK/BC Labels) into four nested responsibility tiers:

| Tier | Name | Governance Rule | AI / ML Policy |
| :--- | :--- | :--- | :--- |
| **T0** | **Open/Public** | Released by an authorized source; Indigenous release requires an affirmative sovereign decision | Permitted |
| **T1** | **Network** | Shared among trusted Indigenous network members via reciprocal protocols (*views, not copies*) | Network approval required / network scope only |
| **T2** | **Negotiated** | Shared with named external partners under formal, revocable FPIC agreements | Per agreement only |
| **T3** | **Sovereign** | Remains under complete Indigenous control; never leaves community systems | **Prohibited** (training & inference) |

**Protective default:** Unclassified Indigenous bulk material defaults to **T3 (Sovereign Restricted)** pending review (while human-directed entry records acknowledged unknowns and documented public federal/state sources are recorded as T0 subject to source conditions). A companion technical specification (**Part 2: Federated Indigenous Data Protocol**, Apache 2.0) is maintained separately.

---

## 2. How This Repository Practices Sovereignty

- **Public specification only (`T0`):** The repo contains only the formal standard (`standard/TSDF-Standard-v0.9.8.md`, `standard/tier-decision-guide.md`), three systematic literature reviews (`literature/`), and the interactive static explainer (`docs/`). No Tribal community data is held.
- **Zero runtime tracking or backend:** The interactive site (`docs/app.js`) embeds all tier definitions, glossary entries, and the 5-step classification decision tree locally and runs entirely in the browser with no accounts, analytics, or API calls (see [Data Access](access.md)).
- **Read-only stewardship & licensing:** Published under **CC BY-NC-SA 4.0** with an explicit **Indigenous Governance Notice** stating that implementations governing Indigenous community data must be developed in partnership with those communities. Issues and pull requests are disabled to preserve the archived specification; amendments go directly to the author.

---

[Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign/) | [Tiered Sovereign Data Framework](README.md) | [Back to pfGuides](../README.md)
