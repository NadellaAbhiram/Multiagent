---
name: video-director
description: >
  This skill should be used when the user asks to "direct the video",
  "plan the shots", "make a director script", "editing script", "plan
  b-roll", "where do I add images", "shot list", or wants AI b-roll
  prompts and a DaVinci Resolve editing plan for a YouTube Short.
version: 0.1.0
---

# Video Director & Edit Planner

Turn a Shorts script (from shorts-scriptwriter) into two deliverables:
a **director script** (shot-by-shot plan with AI b-roll prompts) and an
**editing script** (DaVinci Resolve free, step-by-step timeline plan).

## Inputs

- Required: a `script-<topic>.md` file. Look in the outputs folder or ask.
- Useful context to ask once if unknown: vertical 9:16 confirmed? talking-head
  on camera or pure voiceover?

## Director Script

For every timestamped beat in the script, specify:

- **Shot type**: A-roll (talking head), AI image, AI video clip, screen
  recording, paper figure, diagram, stock-style footage, or text card.
- **Visual description**: exactly what is on screen.
- **AI generation prompt**: copy-paste-ready prompt for free tools.
  Default free stack (see references/free-broll-tools.md):
  - Images: Bing Image Creator / Ideogram free / Leonardo free tier
  - Short motion clips: image-to-video on free tiers, or Ken Burns
    (zoom/pan on a still) done inside DaVinci — prefer Ken Burns when a
    free video credit isn't worth spending.
  - Diagrams: generate clean SVG/PNG diagrams directly (Claude can produce
    these as files) — best for sensor layouts, signal flows, algorithms.
- **Paper figures**: when the brief cites an open-access PDF, prefer the real
  figure (screenshot it) over AI art — note fair-use: cite paper on screen.
- **On-screen text** and where it sits (upper third for Shorts; avoid bottom
  15% — UI overlap).

Prompt-writing rules for AI b-roll: subject + setting + camera angle + motion
+ lighting + style + "vertical 9:16". Keep one consistent style descriptor
across the whole video (e.g., "clean tech-documentary style, dark background,
cyan accents") so shots cut together.

## Editing Script (DaVinci Resolve FREE)

Stay within free-version limits: no Magic Mask, no Smart Reframe, no Noise
Reduction, no 10-bit H.264/H.265 export tricks. Use: Cut/Edit page, Fusion
titles (built-in), Transform keyframes for Ken Burns, Fairlight for audio,
free LUTs optional.

Output a numbered, follow-along plan:

1. Project setup: 1080x1920 timeline, 30 or 60 fps, name convention.
2. Track layout: V1 A-roll / V2 b-roll / V3 text+graphics; A1 VO / A2 music / A3 SFX.
3. Per-beat instructions: what clip goes where, in/out points, transform
   keyframes (zoom 100→110% over beat duration), cut style (hard cuts default;
   max 1–2 transitions per Short).
4. Captions: auto-subtitles not in free version reliably — script burned-in
   text via Text+ per beat, or recommend free caption tools.
5. Audio: music ducking (-12 dB under VO via Fairlight), beat-synced cuts.
6. Export: H.264, 1080x1920, ~25 Mbps, AAC 320 kbps — YouTube Shorts preset.

## Output Format

Save BOTH as one file `direct-<topic-slug>.md` in the outputs folder:

```markdown
# Director & Edit Plan: <Title>

## Asset Checklist (everything to generate/record before editing)
| # | Asset | Type | Source/Prompt | Beat |

## Director Script
[0:00-0:05] Beat 1
- Shot: ...
- Visual: ...
- AI prompt: "..."
- On-screen text: "..."

## Editing Script (DaVinci Resolve Free)
1. ...

## Style Guide (one paragraph: palette, font, motion rules)
```

Also offer to generate the diagram assets (SVG/PNG) directly right now.
