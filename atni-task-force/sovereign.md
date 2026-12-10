---
title: Data Sovereignty
parent: ATNI Task Force
grand_parent: Tool Guides
nav_order: 3
---

# Data Sovereignty and the Tiered Sovereign Data Framework

This repository implements Indigenous Data Sovereignty using the [Tiered Sovereign Data Framework (TSDF)](https://github.com/atniclimate/TieredSovereignDataFramework), endorsed by the Affiliated Tribes of Northwest Indians (ATNI) in Resolution #2026-034 ([adopted PDF](site/library/resolutions/atni-res-2026-034-tiered-sovereign-data-framework.pdf)). Its core operational rule is simple: **hold only T0 and T1, publish only T0, and enforce the boundary in both governance and code.**

## Tier Classification and Scope

The project formally declares its tier scope in [DATA-TIERS.md](DATA-TIERS.md) and publicly documents it on [site/about/index.html](site/about/index.html):

| Tier | Name | Status in This Repo | Where It Lives |
|---|---|---|---|
| **T0** | Open/Public | Held and published | `site/` (tracked in Git; deployed to GitHub Pages) |
| **T1** | Community Network | Held locally only; never published | `planning-T1/`, `files-unsorted/`, `work/` (gitignored) |
| **T2** | Negotiated Partner | Not held and none planned | Handled outside this project if encountered |
| **T3** | Sovereign Restricted | Not held and none planned | Handled outside this project if encountered |

Default-closed rules apply throughout:
- **Uncertain tier stays T1** until the owner makes an explicit decision.
- **Derived writing stays T1** until explicitly released.
- **T2 and T3 material is never ingested**; if encountered, the owner is consulted and it is managed outside this repository.

## Repository Isolation and Publication Boundary

```mermaid
flowchart LR
    T1["Local T1 Workspace (gitignored)<br/>planning-T1/, files-unsorted/, work/"]
    Gate["Owner Release Decision<br/>planning-T1/RELEASE-LOG.md"]
    T0["Public Build (site/)<br/>T0 HTML, JSON, PDFs, self-hosted assets"]
    Checks["Enforcement Gates<br/>• Local: check_t1_leak.py<br/>• CI: validate_public.py"]
    Pages["GitHub Pages CDN<br/>Serves site/ only"]

    T1 -->|explicit owner release| Gate
    Gate -->|T0 inputs & public drafts| T0
    T0 --> Checks
    Checks -->|pass| Pages
```

- **Git isolation ([.gitignore](.gitignore))**: `planning-T1/`, `files-unsorted/`, `work/`, local `.env` files, and AI screening caches/logs (`jev-cache/`, `jev-requests.log`) are excluded from version control so T1 material never enters the public Git history.
- **Isolated deploy root ([.github/workflows/pages.yml](.github/workflows/pages.yml))**: GitHub Pages uploads **only `site/`** (with `include-hidden-files: true` to preserve `site/.nojekyll`), never the repository root.
- **Public-only drafting & anonymization**: Public drafts are written from T0 inputs in `work/public-drafts/` before being poured into `site/`. When a local evidence record names an operator or Nation that cannot be published verbatim, the build holds it back and ships an owner-approved anonymized record instead (e.g., `site/data/claims/anonymized.json`, documented in [CLAUDE.md](CLAUDE.md)).

## Release Governance and AI Boundaries

- **Human release authority**: Moving material from T1 to T0 requires an explicit owner decision recorded in `planning-T1/RELEASE-LOG.md`. Intake pulls ([scripts/intake_pull.py](scripts/intake_pull.py)) snapshot and screen candidates locally in `planning-T1/` without releasing them.
- **No AI training on T1**: T1 material is never used to train AI models.
- **Controlled AI processing**: Sending T1 text to an external service (such as [scripts/jev_release_screen.py](scripts/jev_release_screen.py)) requires owner direction, a semantic human review of the actual payload (because distinctive projects, places, roles, or negotiations can identify a Nation without naming it), and an entry in `planning-T1/AI-PROCESSING-LOG.md`. Automated name screening (`--hold-terms`) is a floor, not clearance, and passing any screen is never a T0 release.

## Automated Enforcement Gates

Two complementary scripts verify the sovereignty boundary before publication:

1. **Local verbatim leak check ([scripts/check_t1_leak.py](scripts/check_t1_leak.py))** — Runs on the owner's machine (where `planning-T1/` exists) before any push. It compares 10-word shingles from T1 Markdown, text, JSON, Word, and PDF files against all visible text, HTML attributes, JSON strings, scripts, SVGs, and PDFs in `site/`. Any overlap with primary T1 sources blocks release (`exit 1`); overlaps with derived planning documents are flagged for human review (`exit 3`).
2. **CI release-boundary check ([scripts/validate_public.py](scripts/validate_public.py))** — Runs locally and in [pages.yml](.github/workflows/pages.yml) prior to every deploy. It fails the build if `site/` contains:
   - Any non-`T0` tier declaration in JSON data files or library entries.
   - Any private directory, local filesystem path, credential/secret pattern, `planning-T1`/`files-unsorted` reference, Google Docs/Drive link, `@atnitribes.org` address, or `mailto:` link (including inside PDF text and metadata).
   - Any external script, stylesheet, font, iframe, tracker, or runtime network primitive (`sendBeacon`, `WebSocket`, `EventSource`, `XMLHttpRequest`, or cross-origin `fetch()`).
   - Any unverified claim or figure lacking a verifiable `https://` source and explicit limits.

## Visitor Privacy and Cultural Guardrails

- **Zero external runtime tracking**: The published site loads only self-hosted HTML, CSS, JavaScript, and fonts from `site/`. It sets no cookies and runs no analytics or third-party scripts. Browser storage is limited to two device-local preferences (light/dark theme and the Library's last-visit date) that are never transmitted.
- **Hosting transparency**: [site/about/index.html](site/about/index.html) explicitly discloses that GitHub Pages logs visitor IP addresses for security purposes per [GitHub Pages documentation](https://docs.github.com/en/pages/getting-started-with-github-pages/what-is-github-pages#data-collection).
- **Consent and representation**: As recorded in [CLAUDE.md](CLAUDE.md) and [docs/RESOURCE-MODEL.md](docs/RESOURCE-MODEL.md), the site never speaks for a Nation, never uses stock Indigenous imagery or motifs, requires individual or Nation consent before publishing names or project photographs, and refuses to reduce sovereignty, consent, or Treaty-reserved rights to a numerical score.
