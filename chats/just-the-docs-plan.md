---
title: Just-the-Docs Refactor Plan
parent: Chats
nav_order: 1
---

# Refactor Plan: `pfGuides` with Just-the-Docs

Refactor `pfGuides` into a searchable, navigable **Just-the-Docs** documentation site published at `https://byandell.github.io/pfGuides/`, while keeping every folder and file clean and readable when browsed directly on GitHub.

## Approved Decisions

- **Deployment method**: GitHub Actions (`.github/workflows/pages.yml` + `Gemfile` with Jekyll 4 and `just-the-docs`).
- **Sidebar structure**: 3-level hierarchy (`Home`, `Tool Guides` → 9 tools, `Videos`, `Chats`).
- **Root homepage**: Keep [README.md](../README.md) as the single homepage via `jekyll-readme-index`.
- **Color scheme**: `light`.
- **Plan archive**: Preserved in `chats/` with [chats/README.md](README.md).

## Initial Repository Audit

- **40 Markdown files** across 10 subdirectories (`TERRA`, `ResIST`, `TieredSovereignDataFramework`, `atni-task-force`, `climate-action-taskforce`, `climate-curriculum`, `dynamic-drought-module`, `ocr-engine-next`, `policy-sentinel`, `video`) plus root [README.md](../README.md).
- **0 files** initially had YAML front matter.
- **12 files** contained ` ```mermaid ` diagrams (`deploy.md`, `access.md`, and `sovereign.md` across 7 tool repos).
- **95 relative `.md` links** (36 pointing to `README.md` / `../README.md`) and **10 bare directory links** (e.g., `[guides](dynamic-drought-module)`).
- [`.gitignore`](../.gitignore) already included standard Jekyll / GitHub Pages ignores (`_site/`, `.jekyll-cache/`, `Gemfile.lock`) plus `video/transcripts/*.vtt` and `*.txt`.

## Phase 1: Jekyll & Just-the-Docs Configuration

1. **Create `_config.yml`**:
   - Site metadata: `title: pfGuides`, `url: https://byandell.github.io`, `baseurl: /pfGuides`.
   - Theme: `just-the-docs` with `color_scheme: light`.
   - Plugins: `jekyll-relative-links` (rewrites `.md` links to `.html`), `jekyll-readme-index` (renders `README.md` as `index.html`), and `jekyll-seo-tag`.
   - **Native Mermaid support**: Enable Just-the-Docs' built-in `mermaid: version: "10.9.1"` so all 12 existing ` ```mermaid ` flowcharts render automatically without custom scripts.
   - Navigation & UX features: `search_enabled: true`, `heading_anchors: true`, `back_to_top: true`, and `aux_links` to the GitHub repo, `atniclimate`, and `DocumentTools`.
   - Exclusions: exclude `video/transcripts/`, `LICENSE`, `Gemfile`, `Gemfile.lock`, and `vendor/` from site output.
2. **Add GitHub Actions Deployment**:
   - `Gemfile` pinning `jekyll` (`~> 4.3`), `just-the-docs` (`~> 0.10.1`), and Jekyll plugins.
   - `.github/workflows/pages.yml` using `actions/checkout`, `ruby/setup-ruby`, `bundle exec jekyll build`, and `actions/deploy-pages`.

## Phase 2: Navigation Hierarchy & Front Matter

Add consistent YAML front matter to all Markdown files while preserving a single `#` H1 heading per file (Just-the-Docs uses `title` for sidebar/breadcrumbs and renders the body `# H1` as the page header):

```text
Home (README.md, nav_order: 1)
├── Tool Guides (tools.md, nav_order: 2)
│   ├── TERRA (TERRA/README.md)
│   │   ├── Deploy (nav_order: 1)
│   │   ├── Data Access (nav_order: 2)
│   │   └── Data Sovereignty (nav_order: 3)
│   ├── Dynamic Drought Module (dynamic-drought-module/README.md)
│   ├── Policy Sentinel (policy-sentinel/README.md)
│   ├── ResIST (ResIST/README.md)
│   ├── Tiered Sovereign Data Framework (TieredSovereignDataFramework/README.md)
│   ├── ATNI Task Force (atni-task-force/README.md)
│   ├── Climate Action Taskforce (climate-action-taskforce/README.md)
│   ├── Climate Curriculum (climate-curriculum/README.md)
│   └── OCR Engine Next (ocr-engine-next/README.md)
├── Videos (video/README.md, nav_order: 3)
│   ├── Part I: Definitions & Talent Foundation (nav_order: 1)
│   ├── Part II: What Works for Indian Country (nav_order: 2)
│   ├── Part III: Paths Forward & Potential Resources (nav_order: 3)
│   └── AIHEC Series Notes (nav_order: 4)
└── Chats (chats/README.md, nav_order: 4)
    └── Just-the-Docs Refactor Plan (nav_order: 1)
```

## Phase 3: Link, Syntax & Rendering Hygiene

1. **Bare Directory Links**: Update bare directory links in [README.md](../README.md) (e.g., `[guides](dynamic-drought-module)` → `` `[guides](dynamic-drought-module/)` ``) so trailing slashes resolve cleanly on GitHub Pages.
2. **Relative `.md` Links**: Keep relative `.md` links working in both GitHub and Jekyll via `jekyll-relative-links` + `jekyll-readme-index`; fix any stale links (e.g., `video/aihec.md` pointing to the moved `video.md`).
3. **Kramdown Escaping Check**: Replace unnecessary `\$` escapes in `video/` with plain `$` where Kramdown (without MathJax) would otherwise render a literal backslash.
4. **Mermaid Compatibility**: Verify all 12 ` ```mermaid ` blocks use valid fenced Mermaid syntax.
5. **Preserve Non-Tool Folders & `.gitignore`**: Keep `video/transcripts/` excluded from the published site while remaining available locally.

## Phase 4: Verification

1. **Front Matter & Navigation Graph Audit**: Programmatically verify every `.md` file has valid YAML front matter, every `parent` / `grand_parent` reference matches an existing page `title`, and `nav_order` values are consistent.
2. **Link & H1 Audit**: Verify zero broken relative links and exactly one `#` H1 per file across all pages.
3. **Config & Workflow Validation**: Validate `_config.yml` and `.github/workflows/pages.yml` YAML syntax and run a local Jekyll build if Ruby gems are available.

## Next Steps (Manual)

1. Review changes, then run `git add`, `git commit`, and `git push` manually.
2. In the GitHub repository settings (`Settings → Pages → Build and deployment`), set **Source** to **GitHub Actions** to publish the site to `https://byandell.github.io/pfGuides/`.

---

[Back to Chats](README.md) | [Back to pfGuides](../README.md)
