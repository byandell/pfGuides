---
title: AIHEC Series Notes
parent: Videos
nav_order: 4
---

# AIHEC Series Notes

- [Extraction Results](#extraction-results)
- [Prompts & Decisions Recorded](#prompts--decisions-recorded)
- [Series-Specific Caveats & Attribution](#series-specific-caveats--attribution)

## Extraction Results

| Video | ID | Upload Date | Duration | Captions | Normalized Blocks | Output Outline |
| --- | --- | --- | --- | --- | --- | --- |
| Part I | `EJWq1da3HYc` | 2024-04-01 | 1:21:50 (4,910 s) | Auto-generated (`en`) | 1,877 lines → 158 blocks | [advanced_manufacture1.md](advanced_manufacture1.md) |
| Part II | `lehb7-IMgjE` | 2024-04-16 | 1:22:49 (4,969 s) | Auto-generated (`en`) | 1,795 lines → 159 blocks | [advanced_manufacture2.md](advanced_manufacture2.md) |
| Part III | `5EzwkM1wUeo` | 2024-04-29 | 1:35:43 (5,743 s) | Auto-generated (`en`) | 2,191 lines → 184 blocks | [advanced_manufacture3.md](advanced_manufacture3.md) |

## Prompts & Decisions Recorded

1. **Initial prompt**:
   > AIHEC videos: Create a plan to capture outlines of the videos (parts I, II, III) linked in `video/README.md` with timestamps and other useful features.
2. **Plan review & naming decisions**:
   - Save extracted transcripts under `video/transcripts/`, add a link to `video/` in the root [README.md](../README.md), and include speaker tables, Q&A breakdowns, mentioned organizations/programs, acronyms glossaries, notable quotes, and `pfGuides` connections.
   - Name the outline files `advanced_manufacture1.md`, `advanced_manufacture2.md`, and `advanced_manufacture3.md`.
   - Separate the generic, portable workflow into [Video Outline Capture Workflow](https://byandell.github.io/DocumentTools/guides/video.html) while keeping AIHEC-specific context here.
3. **WebVTT & copyright follow-up**:
   > How does one use `*.vtt` files? Since these are extracted from AIHEC video channel, are there any copyright or other constraints?
   - Decision: Keep `video/transcripts/*.vtt` and `video/transcripts/*.txt` locally for audit/re-processing and exclude them from Git via [`.gitignore`](../.gitignore).

## Series-Specific Caveats & Attribution

- All three videos had YouTube auto-generated English captions only (no manual subtitles or creator-defined YouTube chapters).
- Proper nouns frequently garbled in auto-captions (e.g., *Atcitty*, *Kustas*, *Boisvert*, *McAtee*, *Cankdeska Cikana*, *Archytas*, *AIHEC*) are noted explicitly in each part's Speakers table.
- In Part III, the YouTube description lists **Robin Fernkas**, who was out ill; **Jen Smith** (DOL/ETA) stepped in to deliver the presentation.
- In Part I, Patrick Freeland notes the recordings may be used in TCU curricula; full verbatim transcripts remain local (gitignored) out of respect for AIHEC copyright, YouTube ToS, and speaker consent/accuracy unless permission is obtained to host them publicly.
