---
title: Deploy
parent: Climate Curriculum
grand_parent: Tool Guides
nav_order: 1
---

# Climate Change Curriculum

## Prompt

Using `https://byandell.github.io/DocumentTools/github/pages/serverless/`, explain concisely how this repo gets deployed to produce `https://atniclimate.github.io/climate-curriculum/`. Avoid duplication of content. Use mermaid for any flowchart.

## Response

Following the serverless static architecture principles described in [DocumentTools: Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), this repository operates with **zero application backend server** (no active R/Shiny or Python server). GitHub Pages acts as a high-speed static CDN, and all computation and rendering run entirely on the visitor's device.

---

### Deployment Architecture & Lifecycle

```mermaid
flowchart TD
    subgraph Dev["1. Local Source & Build"]
        direction TB
        Src["Editable Sources<br/>• source/template.html & columbia_svg.json<br/>• curriculum/*.md & source/handout/<br/>• docs/img/ & docs/fonts/"]
        Build["Python Build Engines<br/>• python source/build.py<br/>• python tools/print_pdf.py & handout.py"]
        Gates["Deterministic Local Gates<br/>• tools/check.py (offline, style, network)<br/>• tools/probe.js (Playwright layout & a11y)"]
        Dist["Production Bundle<br/>docs/index.html, docs/downloads/<br/>+ docs/.nojekyll"]
        Src --> Build --> Dist
        Dist --> Gates
    end

    subgraph GitHub["2. GitHub Pages Deployment"]
        direction TB
        Main["Merge to 'main' Branch<br/>git push origin main"]
        PagesCDN["GitHub Pages CDN<br/>Serves 'main:/docs' directly<br/>(.nojekyll bypasses Jekyll)"]
        Main --> PagesCDN
    end

    subgraph Client["3. Client Execution"]
        direction TB
        Browser["User Browser / School Chromebook<br/>• Loads static HTML, CSS, JS, SVG, and fonts<br/>• Local execution (localStorage only)<br/>• 100% offline-capable"]
    end

    Dist --> Main
    PagesCDN --> Browser
```

---

### Step-by-Step Breakdown

1. **Local Build & Assembly**:
   - Developers edit the master workshop template in `source/template.html` and Markdown curriculum sources in `curriculum/`.
   - Running `python source/build.py` injects the map vector geometry from `source/columbia_svg.json` into the template, compiling the single-file workshop output to `docs/index.html`.
   - Running `python tools/print_pdf.py` and `python tools/handout.py` (using headless Chrome and PyMuPDF) compiles curriculum Markdown and `source/handout/` assets into printable PDFs and HTML working drafts under `docs/downloads/` (while unapproved print drafts stay in git-ignored `private/`).

2. **Deterministic Quality Gates**:
   - Before committing, `check.py` verifies strict constraints: no external CDNs or network calls, no missing local media, correct slide IDs, and ATNI editorial style rules.
   - `probe.js` (via Playwright) checks responsiveness, tap target sizes, and accessibility standards across target viewports.

3. **Publishing via Native GitHub Pages (`main:/docs`)**:
   - Unlike projects that compile in the cloud using GitHub Actions, this repo uses GitHub Pages' native branch/folder deployment model pointing directly to `main:/docs`.
   - The presence of `docs/.nojekyll` instructs GitHub Pages to bypass Jekyll processing and serve the files directly as static assets.
   - When changes are committed and merged into the `main` branch, GitHub Pages automatically deploys the contents of `docs/` to `https://atniclimate.github.io/climate-curriculum/`.

4. **Client-Side Execution**:
   - The visitor's browser downloads the static bundle directly from the GitHub Pages CDN.
   - Navigation, slide state, and map interactions run purely in client-side JavaScript without backend calls. Any user input remains in browser `localStorage`, ensuring the site operates fully offline.

---

### Implementation Comparison

| Architectural Layer | Dynamic Drought Module (in `serverless.html`) | Climate Curriculum (this repo) |
| --- | --- | --- |
| **Build Toolchain** | Node.js, TypeScript, Vite, `npm run build` | Python (`source/build.py`, `tools/print_pdf.py`, `tools/handout.py`) |
| **Output Directory** | Ephemeral `dist/` | Tracked `docs/` directory (`index.html`, `downloads/`, `img/`, `fonts/`) |
| **Deployment Mechanism** | GitHub Actions (`deploy.yml` with OIDC) | Native GitHub Pages (`main:/docs` with `.nojekyll`) |
| **Data & Assets** | Bundled PMTiles & public REST APIs | Self-contained inline SVG, local fonts/images, and static PDF/HTML downloads |
