# Patrick Freeland Videos

Timestamped outlines and reference tables for the three-part NSF-funded webinar series moderated by Patrick Freeland on the [American Indian Higher Education Consortium (AIHEC) YouTube channel](https://www.youtube.com/@americanindianhighereducat1437).

## Advanced Manufacturing in Tribal Nations (Parts I–III)

| Part | Outline | YouTube Video | Date | Duration | Primary Focus |
| --- | --- | --- | --- | --- | --- |
| **Part I** | [advanced_manufacture1.md](advanced_manufacture1.md) | [Watch Part I](https://www.youtube.com/watch?v=EJWq1da3HYc) | 2024-04-01 | 1:21:50 | Defining advanced manufacturing, Indigenous roots, Sandia metal 3D printing, Fab Labs, New Collar badges, NCATC / 1:2:7 ratio, BILT governance |
| **Part II** | [advanced_manufacture2.md](advanced_manufacture2.md) | [Watch Part II](https://www.youtube.com/watch?v=lehb7-IMgjE) | 2024-04-16 | 1:22:49 | *What Works for Indian Country*: ungraded TCU project labs, NASA Artemis & UND satellite campus, <\$100k microfactory blueprint, NIST MEP, leapfrogging |
| **Part III** | [advanced_manufacture3.md](advanced_manufacture3.md) | [Watch Part III](https://www.youtube.com/watch?v=5EzwkM1wUeo) | 2024-04-29 | 1:35:43 | *Paths Forward & Potential Resources*: 37-TCU realities & partnership principles, Industry 4.0 workforce playbook, DOL/WIOA grants, EO 14112 reforms, open curricula |

## Series Progression & Cross-Cutting Themes

1. **Part I → Definitions & Talent Foundation**: Grounds advanced manufacturing in Indigenous craftsmanship and language (*the hand never leaves*), introduces the **1:2:7 ratio** (1 PhD : 2 engineers : 7 technicians), stackable "new collar" badges, STEAM/mechatronics, and **manufacturing sovereignty**.
2. **Part II → Working Models in Indian Country**: Moves into live execution—TCU project-based labs (Cankdeska Cikana & UTTC), university satellite partnerships (UND), tribally owned contract-manufacturing microfactories (<2,000 sq. ft., <\$100k) scaling from *Builders → Thinkers → IP Creators*, and NIST MEP support.
3. **Part III → Playbooks & Federal Resources**: Connects 37-TCU institutional realities (6/6 teaching loads, net value-add partnerships) with an Industry 4.0 workforce playbook and actionable federal funding (WIOA Sec. 166, Registered Apprenticeships, SCC, WORC, YouthBuild, EO 14112 match waivers) plus free open curricula (`careeronestop.org`, SkillsCommons).

## Extraction Log & Notes (AIHEC Series)

### Extraction Results

| Video | ID | Upload Date | Duration | Captions | Normalized Blocks | Output Outline |
| --- | --- | --- | --- | --- | --- | --- |
| Part I | `EJWq1da3HYc` | 2024-04-01 | 1:21:50 (4,910 s) | Auto-generated (`en`) | 1,877 lines → 158 blocks | [advanced_manufacture1.md](advanced_manufacture1.md) |
| Part II | `lehb7-IMgjE` | 2024-04-16 | 1:22:49 (4,969 s) | Auto-generated (`en`) | 1,795 lines → 159 blocks | [advanced_manufacture2.md](advanced_manufacture2.md) |
| Part III | `5EzwkM1wUeo` | 2024-04-29 | 1:35:43 (5,743 s) | Auto-generated (`en`) | 2,191 lines → 184 blocks | [advanced_manufacture3.md](advanced_manufacture3.md) |

### Prompts & Decisions Recorded

1. **Initial prompt**:
   > AIHEC videos: Create a plan to capture outlines of the videos (parts I, II, III) linked in `video/README.md` with timestamps and other useful features.
2. **Plan review & naming decisions**:
   - Save extracted transcripts under `video/transcripts/`, add a link to `video/` in the root [README.md](../README.md), and include speaker tables, Q&A breakdowns, mentioned organizations/programs, acronyms glossaries, notable quotes, and `pfGuides` connections.
   - Name the outline files `advanced_manufacture1.md`, `advanced_manufacture2.md`, and `advanced_manufacture3.md`.
   - Separate the generic, portable workflow into [video.md](video.md) while keeping AIHEC-specific context here.
3. **WebVTT & copyright follow-up**:
   > How does one use `*.vtt` files? Since these are extracted from AIHEC video channel, are there any copyright or other constraints?
   - Decision: Keep `video/transcripts/*.vtt` and `video/transcripts/*.txt` locally for audit/re-processing and exclude them from Git via [`.gitignore`](../.gitignore).

### Series-Specific Caveats & Attribution

- All three videos had YouTube auto-generated English captions only (no manual subtitles or creator-defined YouTube chapters).
- Proper nouns frequently garbled in auto-captions (e.g., *Atcitty*, *Kustas*, *Boisvert*, *McAtee*, *Cankdeska Cikana*, *Archytas*, *AIHEC*) are noted explicitly in each part's Speakers table.
- In Part III, the YouTube description lists **Robin Fernkas**, who was out ill; **Jen Smith** (DOL/ETA) stepped in to deliver the presentation.
- In Part I, Patrick Freeland notes the recordings may be used in TCU curricula; full verbatim transcripts remain local (gitignored) out of respect for AIHEC copyright, YouTube ToS, and speaker consent/accuracy unless permission is obtained to host them publicly.

## Supporting Files

- [Video Outline Capture Workflow](https://byandell.github.io/DocumentTools/guides/video.html) — Generic, portable workflow for capturing video outlines, plus WebVTT usage and copyright/attribution guidance.
- [transcripts/metadata.json](transcripts/metadata.json) — Compact AIHEC series metadata summary (raw `.en.vtt` captions and normalized `.txt` transcripts are kept locally and excluded via [`.gitignore`](../.gitignore)).

---

[Back to pfGuides](../README.md)
