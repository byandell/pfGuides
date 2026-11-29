# Deploy

## Prompt

Using [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html)
as a guide, explain concisely how this repo gets deployed.

## Response

**It is not deployed to the web or GitHub Pages.** Unlike the projects in [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html), `ocr-engine-next` is a private, source-available native Rust engine ([README.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/README.md#L3-L14), [README.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/README.md#L244-L260)). It has **no hosted service, no GitHub Pages site, no published crates, and no distributed release binaries** — "deployment" means an Authorized Collaborator clones the repo and builds/runs it locally.

### Mapped to the `serverless.html` Architecture Matrix

| Dimension | `serverless.html` Pattern | `ocr-engine-next` |
| :--- | :--- | :--- |
| **Publishing Target** | `docs/`, `site/`, or ephemeral `dist/` on GitHub Pages CDN | **None** — local native binary (`crates/ocr-cli`) run directly on the user's machine |
| **Deployment Method** | Native GitHub Pages (`main:/docs`) or `actions/deploy-pages` | **Local source build** (`cargo build --workspace` + local `bin/pdfium.dll` & Tesseract 5) |
| **Build Toolchain** | Node/Vite, Python, or zero-build HTML/JS | Rust (`cargo`, `rustfmt`, `clippy`, `cargo-deny`) + PowerShell 7 ([fetch_pdfium.ps1](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/scripts/fetch_pdfium.ps1), [gates.ps1](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/scripts/gates.ps1)) |
| **GitHub Actions Role** | Build + gate + publish to Pages | **Read-only CI verification only** ([ci.yml](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/.github/workflows/ci.yml#L56-L58) uses `permissions: contents: read`; nothing is published) |
| **Governance & Quality Gates** | Pre-deploy leak checks (e.g., `validate_public.py`) | **Sovereignty guard + full Cargo/deny gates** blocking CI if any non-synthetic document or banned network crate enters the tree |
| **Post-Deploy Audit** | Live DOM/CSP/accessibility checks | Local runtime checks via `ocr-cli doctor` and `ocr-cli preflight` ([README.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/README.md#L148-L153), [README.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/README.md#L205-L217)) |

### The Lifecycle at a Glance

1. **Local setup ("deployment" to a workstation)** ([README.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/README.md#L126-L153)):
   - Install Rust (1.89+), Tesseract 5 (with language packs), and `cargo-deny`.
   - On Windows, run `.\scripts\fetch_pdfium.ps1` to download the SHA-256-verified `pdfium.dll` into gitignored `bin/` (on macOS/Linux, supply PDFium via `OCR_PDFIUM_LIBRARY` or the system path).
   - Build and verify readiness locally with `cargo build --workspace` and `cargo run -p ocr-cli -- doctor`, then process local PDFs via `ocr-cli document` or `ocr-cli batch`.
2. **Automated CI verification (no publishing)** ([ci.yml](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/.github/workflows/ci.yml), [GITHUB_OPERATIONS.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/docs/development/GITHUB_OPERATIONS.md#L15-L32)):
   - Runs the **sovereignty guard** first (verifying every tracked document-like file matches the pinned synthetic fixture digests).
   - Runs dependency-free build, test, lint, and `cargo deny check` gates on Ubuntu and Windows, followed by the full PDFium + Tesseract test suite on Windows.
   - Branch rulesets protect `main` and `contract-*` tags; [gates.ps1](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/scripts/gates.ps1) mirrors the same gates locally before merge.
3. **Future browser/UI surfaces**: [crates/ocr-wasm/README.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/crates/ocr-wasm/README.md) and [frontend/README.md](file:///Users/brianyandell/Documents/GitHub/pf/ocr-engine-next/frontend/README.md) are reserved placeholders for a future **local** review/WASM interface — not active workspace members or web deployments.
