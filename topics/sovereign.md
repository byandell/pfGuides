---
title: Data Sovereignty
parent: Topics
nav_order: 4
---

# Data Sovereignty Roadmap

Portfolio-wide status of Indigenous Data Sovereignty and **Tiered Sovereign Data Framework (TSDF)** adoption across all nine ATNI Climate repositories, synthesized from `<tool>/sovereign.md`. For the generalized TSDF explanation, CARE/OCAP® context, and data-science takeaways, see [Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign/) and the [TSDF Interactive Site](https://atniclimate.github.io/TieredSovereignDataFramework/).

- [TSDF Posture Matrix Across All 9 Tools](#tsdf-posture-matrix-across-all-9-tools)
- [Cross-Cutting Technical Safeguards](#cross-cutting-technical-safeguards)
- [Roadmap & Portfolio Gaps](#roadmap--portfolio-gaps)

---

## TSDF Posture Matrix Across All 9 Tools

| Tool | Role / Tier Posture | Key Technical Safeguards | AI & Telemetry Posture | Guide |
| :--- | :--- | :--- | :--- | :--- |
| **Tiered Sovereign Data Framework** | **Defines TSDF v0.9.8** (T0–T3 standard, T3 bulk default; CC BY-NC-SA 4.0) | Read-only archived spec; zero runtime data collection | Formal AI/ML tier matrix (T3 prohibited); zero analytics | [sovereign](../TieredSovereignDataFramework/sovereign.md) |
| **TERRA** | T0 public showcase; presents TSDF target architecture | Root `/*` `.gitignore` allowlist; metadata-stripped photos; opt-in iframe | Zero telemetry; explicitly distinguishes target vs. current compliance | [sovereign](../TERRA/sovereign.md) |
| **Dynamic Drought Module** | T0 public baseline + empty deployer slots (`tribal`, `treaty`) | Live-fetched Census/BIA layers (`no-store`, never copied/blended); DDM Community License 1.0 | Zero accounts/cookies/analytics; Worker observability disabled | [sovereign](../dynamic-drought-module/sovereign.md) |
| **Policy Sentinel** | T0 public demo + loopback (`127.0.0.1`) private boundary | Structural Nation-name masking; personal/parcel guards; `AuthorizedPrivateContextAdapter`; exact `docs/` allowlist | Search terms in `POST` body; zero Worker logs; browser-local notes | [sovereign](../policy-sentinel/sovereign.md) |
| **ResIST** | Local T0–T3 pool; **publish T0 only** | SHA-256 manifest-derived tiers (never filename/caller); monotonic `max_tier`; `pool_max_tier`; offline `netguard` | Rejects AI-generated provenance (`FORBIDDEN_PROVENANCE`); verbatim quotes | [sovereign](../ResIST/sovereign.md) |
| **ATNI Task Force** | **Hold T0/T1; publish T0 only** (`DATA-TIERS.md`) | Gitignored T1 folders; local `check_t1_leak.py` (10-word shingles); CI `validate_public.py`; `RELEASE-LOG.md` | No AI training on T1; logged human review (`AI-PROCESSING-LOG.md`); zero trackers | [sovereign](../atni-task-force/sovereign.md) |
| **Climate Action Taskforce** | T0 public presentation + operational TSDF guide | `.gitignore` isolation; local `validate_public.py`; local QR SVGs; honest missingness qualification | Zero analytics; browser-only notes; explicitly notes public ≠ AI training consent | [sovereign](../climate-action-taskforce/sovereign.md) |
| **Climate Curriculum** | T0 public educational workshop (pre-TSDF manifest) | Gitignored `library/` & `private/`; bracketed placeholders require Tribal confirmation; `tools/check.py` zero-egress gate | Zero analytics/transmission; classroom notes in browser `localStorage` only | [sovereign](../climate-curriculum/sovereign.md) |
| **OCR Engine Next** *(private)* | **Local-only air-gapped engine** (adapts TSDF IEEE 2890-2025 profile) | Banned network crates (`deny.toml`); `no_egress.rs` proof; synthetic-only CI guard; opaque governance envelopes | Zero egress; non-inference (`known`/`unknown`/`withheld`/`not_applicable`); local hash-chained ledger | [sovereign](../ocr-engine-next/sovereign.md) |

---

## Cross-Cutting Technical Safeguards

Across the nine repositories, sovereignty is enforced through six recurring code-level mechanisms rather than policy documents alone:

1. **Fail-closed defaults & derived classification**: Unclassified bulk data defaults to **T3** (`TSDF`, `ResIST`); tiers derive from SHA-256 manifests and propagate monotonically (`ResIST`) rather than trusting filenames or caller labels.
2. **Hard repository & publication boundaries**: Gitignored private/T1 workspaces (`atni-task-force`, `climate-curriculum`, `climate-action-taskforce`, `ResIST`, `ocr-engine-next`) paired with automated leak scanners (`check_t1_leak.py`, `validate_public.py`, `scan-source-boundary.mjs`, CI synthetic-fixture guard).
3. **Zero surveillance & browser-local state**: No accounts, cookies, analytics, or Worker search/map logs (`dynamic-drought-module`, `policy-sentinel`, `atni-task-force`, `climate-action-taskforce`, `climate-curriculum`, `TERRA`).
4. **Live-fetch or bring-your-own-data custody**: Read authoritative federal boundaries live without copying (`dynamic-drought-module`), provide empty deployer-owned slots (`tribal`, `treaty`), or run entirely on local workstations (`ocr-engine-next`, `ResIST` local face, `policy-sentinel` loopback).
5. **Non-inference & honest provenance**: Never infer Tribal affiliation, authority, or completeness (`ocr-engine-next`, `policy-sentinel`, `climate-action-taskforce`); stamp provenance back to official sources and record explicit `unknown`/`withheld` states.
6. **Explicit AI/ML boundaries**: Prohibit AI training on T1–T3 data (`TSDF`, `atni-task-force`), reject generative alteration of authoritative records (`ResIST`), and log any human-approved external AI screening (`atni-task-force`).

---

## Roadmap & Portfolio Gaps

- **TSDF v0.9.8 → v1.0 & portfolio review**: As noted in [TERRA/sovereign.md](../TERRA/sovereign.md), no application yet claims full TSDF v1.0 certification; a cross-portfolio **TSDF Review** and ATNI resolution path (building on ATNI Resolution #2026-034) remain key milestones.
- **Move `ocr-engine-next` provenance from `observe` to `enforce`**: Currently `enforce` mode is rejected pending a ratified release gate (`ocr-engine-next/sovereign.md`).
- **Align `climate-curriculum` with TSDF metadata**: While `climate-curriculum` already enforces strict offline custody and Tribal consent rules, adding an explicit TSDF tier posture note (matching `DATA-TIERS.md` in `atni-task-force`) would unify governance documentation across all 9 repos.
- **Federated self-hosting readiness**: Documenting repeatable self-hosting runbooks (building on `dynamic-drought-module`'s deployer slots and `ocr-engine-next`'s `sovereign_onprem_node` / `tribal_cloud_enclave` profiles) will help Tribal Nations operate their own instances independently.

---

[Topics](README.md) | [Data Access](access.md) | [Repository Design](design.md) | [Back to pfGuides](../README.md)
