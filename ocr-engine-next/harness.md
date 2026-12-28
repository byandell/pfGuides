---
title: AI & Execution Harness
parent: OCR Engine Next
grand_parent: Tool Guides
nav_order: 5
---

# OCR Engine Next: Execution & Assurance Harness

`ocr-engine-next` is the portfolio's flagship **local-first execution and assurance harness** (abstracted in [DocumentTools: Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/tools/harness/#harness-for-document-content-analysis)). Its defining rule is that **material content must not silently disappear**: if the engine cannot extract, preserve, classify, or publish something, the harness surfaces that outcome explicitly as failure or review evidence.

---

## Execution Pipeline Flow

```mermaid
flowchart LR
  Doc["1. Runtime Diagnostics<br/>ocr-cli doctor"] --> Pre["2. Read-Only Preflight<br/>inventory &amp; readiness"]
  Pre --> Key["3. Deterministic Work Key<br/>SHA-256 + validated config"]
  Key --> OCR["4. Native OCR Pipeline<br/>PDFium + Tesseract"]
  OCR --> Stage["5. Private Staging<br/>atomic sync + commit marker"]
  Stage --> Out["6. Manifest, SQLite &amp;<br/>IEEE 2890 Provenance"]
```

---

## Core Harness Layers

| Layer | Role in `ocr-engine-next` |
| :--- | :--- |
| **Runtime & Preflight** | `ocr-cli doctor` resolves PDFium and Tesseract versions/language packs without opening a document; `preflight` inventories a batch and checks source limits without inventing duration estimates. |
| **Deterministic Execution** | Every reusable unit of work is keyed by `source_sha256`, validated configuration, engine version, output schema, contract version, and artifact selection — volatile timestamps and run IDs cannot alter content artifacts. |
| **Transactional Staging & Resume** | Outputs write to private staging, sync, publish without overwriting conflicts, and finalize with a checksum-bearing commit marker. Interrupted runs are detected via commit markers and SHA-256 inventories so matching work skips safely while incomplete work retries or rejects. |
| **Resource & Failure Scoping** | Enforces limits on source size, page count, rendered pixels, region count, artifact size, and subprocess timeouts; scopes errors as fatal, document, page, region, or artifact failures rather than empty content. |
| **Verification & Sovereignty** | Pure Rust tests (`F2` gate), `clippy`, formatting, `cargo deny check`, `no_egress.rs`, and `source_hygiene.rs` (Decision D6 separating engineering terms from governance tiers) run without real PDFs. Controlled PDFium/Tesseract validation stays separate. |
| **Governed Evaluation & Provenance** | Committed JSON schemas define corpus coverage and accuracy measures (CER, WER, reading order, layout F1, table structure, silent loss, determinism); optional local IEEE 2890-2025 ledger operates in `disabled` or `observe` mode only. |

---

[AI & Execution Harnesses Roadmap](../topics/harness.md) | [OCR Engine Next](README.md) | [Back to pfGuides](../README.md)
