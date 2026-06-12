# YouTube Captions (English) — SRT/VTT Standards

## Cue rules
- Max 2 lines per cue; ~42 characters per line.
- Duration 1-7 seconds per cue; minimum gap 80ms between cues; never overlapping.
- Break lines at phrase boundaries — never split article+noun, preposition+object, or a person's name across lines.
- No orphan words (a line with a single short word).

## Style
- Confirm verbatim vs clean read. Clean read (default): drop fillers (um, uh, like), false starts, repeated words; keep meaning intact.
- Sentence case with normal punctuation. Numbers: spell out one-nine, digits for 10+.
- Sound events in brackets when relevant: [applause], [music].
- Speaker labels (NAME:) only for multi-speaker videos.

## SRT format
```
1
00:00:01,000 --> 00:00:03,400
First caption line here,
second line if needed.
```
`HH:MM:SS,mmm` with a comma; blank line between cues; sequential numbering from 1. VTT: same content, `WEBVTT` header, period instead of comma.

## Timing without timestamps
Estimate at ~150 words/minute spoken pace, then label the delivery "timing estimated — verify against video" and offer a timed revision pass.

## QA
File parses (no overlaps, valid timecodes), spelling, consistent labels, flagged [inaudible] segments listed in the delivery note.

## Add-ons to offer
SEO title (<70 chars), description with keywords + links, chapter markers (00:00 format).
