---
title: Videos
nav_order: 4
has_children: true
---

# Patrick Freeland Videos

Timestamped outlines and reference tables for the three-part NSF-funded webinar series moderated by Patrick Freeland on the [American Indian Higher Education Consortium (AIHEC) YouTube channel](https://www.youtube.com/@americanindianhighereducat1437).

- [Advanced Manufacturing in Tribal Nations](#advanced-manufacturing-in-tribal-nations)
- [Video Creation Notes](#video-creation-notes)

## Advanced Manufacturing in Tribal Nations

This is a series of videos that Patrick Freeland moderated for AIHEC in April 2024.

### Part I: Definitions & Talent Foundation

- **Outline**: [advanced_manufacture1.md](advanced_manufacture1.md) | **Video**: [Watch Part I](https://www.youtube.com/watch?v=EJWq1da3HYc) (2024-04-01, 1:21:50)
- **Primary Focus**: Defining advanced manufacturing, Indigenous roots, Sandia metal 3D printing, MIT Fab Labs, New Collar badges, NCATC / 1:2:7 ratio, BILT governance.

Grounds advanced manufacturing in Indigenous craftsmanship and language (*the hand never leaves*), introducing the **1:2:7 ratio** (1 PhD : 2 engineers : 7 technicians), stackable "new collar" badges, STEAM/mechatronics, and **manufacturing sovereignty**.

### Part II: What Works for Indian Country

- **Outline**: [advanced_manufacture2.md](advanced_manufacture2.md) | **Video**: [Watch Part II](https://www.youtube.com/watch?v=lehb7-IMgjE) (2024-04-16, 1:22:49)
- **Primary Focus**: Ungraded TCU project labs, NASA Artemis & UND satellite campus, <\$100k microfactory blueprint, NIST MEP, leapfrogging.

Moves into live execution—TCU project-based labs (Cankdeska Cikana & UTTC), university satellite partnerships (UND), tribally owned contract-manufacturing microfactories (<2,000 sq. ft., <\$100k) scaling from *Builders → Thinkers → IP Creators*, and NIST MEP support.

### Part III: Paths Forward & Potential Resources

- **Outline**: [advanced_manufacture3.md](advanced_manufacture3.md) | **Video**: [Watch Part III](https://www.youtube.com/watch?v=5EzwkM1wUeo) (2024-04-29, 1:35:43)
- **Primary Focus**: 37-TCU realities & partnership principles, Industry 4.0 workforce playbook, DOL/WIOA grants, EO 14112 reforms, open curricula.

Connects 37-TCU institutional realities (6/6 teaching loads, net value-add partnerships) with an Industry 4.0 workforce playbook and actionable federal funding (WIOA Sec. 166, Registered Apprenticeships, SCC, WORC, YouthBuild, and EO 14112 match waivers) plus free open curricula (`careeronestop.org`, SkillsCommons).

### Summary

| Part | Outline | YouTube Video | Date | Duration |
| --- | --- | --- | --- | --- |
| **Part I** | [advanced_manufacture1.md](advanced_manufacture1.md) | [Watch Part I](https://www.youtube.com/watch?v=EJWq1da3HYc) | 2024-04-01 | 1:21:50 |
| **Part II** | [advanced_manufacture2.md](advanced_manufacture2.md) | [Watch Part II](https://www.youtube.com/watch?v=lehb7-IMgjE) | 2024-04-16 | 1:22:49 |
| **Part III** | [advanced_manufacture3.md](advanced_manufacture3.md) | [Watch Part III](https://www.youtube.com/watch?v=5EzwkM1wUeo) | 2024-04-29 | 1:35:43 |

## Video Creation Notes

These outlines were generated using the `video-outline` skill in [DocumentSkills](https://github.com/byandell/DocumentSkills), which captures YouTube metadata and English WebVTT captions locally (`yt-dlp`, `jq`, and normalized ~30-second caption blocks) while excluding raw `.vtt`/`.txt` transcripts from Git and Jekyll builds.

- **Embedded Player & Seeking**: Each outline embeds the YouTube video (`<iframe>`) with in-place timestamp seeking and a live speaker indicator driven by `_includes/head_custom.html` and page `speakers:` frontmatter. Click any timestamp below the player to jump to that section (Cmd/Ctrl-click to open on YouTube). In the GitHub repo view, the `<iframe>` is not rendered and timestamp links open YouTube directly.
- **Series Details**: See [AIHEC Series Notes](aihec.md) for extraction counts, caption caveats, and attribution for these three videos.
- **Workflow & Embedding Guides**: See [Document Tools](https://byandell.github.io/DocumentTools) for the [Video Outline Capture Workflow](https://byandell.github.io/DocumentTools/guides/video/) and [Embed Objects in GitHub Pages](https://byandell.github.io/DocumentTools/github/pages/embed/).

---

[Back to pfGuides](../README.md)
