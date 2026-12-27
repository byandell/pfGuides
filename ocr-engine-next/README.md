---
title: OCR Engine Next
parent: Tool Guides
nav_order: 9
has_children: true
---

# OCR Engine Next

Guides for **`ocr-engine-next`**—a private, local-first, strictly offline Rust OCR engine designed so Tribal-government documents never leave the local machine. There is no public website or GitHub Pages deployment.

## Guides

- [Deploy](deploy.md) — Local workstation build/setup and read-only CI verification (no web publishing).
- [Data Access](access.md) — Zero runtime network access, compile-time crate bans, and no-egress tests.
- [Data Sovereignty](sovereign.md) — Offline custody, synthetic-only repository fixtures, and sovereignty guards.
- [Repository Design](design.md) — Local-only Rust workspace (`Cargo.toml`, `crates/`, `deny.toml`), read-only CI, and strict local custody.
- [AI & Execution Harness](harness.md) — 11-part local document-analysis harness (`doctor`, `preflight`, SHA-256 work keys, staged commit markers, and evaluation schemas).

---

[Back to pfGuides](../README.md)
