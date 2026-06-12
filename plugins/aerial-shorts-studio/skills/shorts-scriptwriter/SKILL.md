---
name: shorts-scriptwriter
description: >
  This skill should be used when the user asks to "write a script",
  "make a Shorts script", "turn this research into a video", "script this
  topic", or wants narration/voiceover text for a YouTube Short about
  aerial robotics, drones, sensors, or related tech.
version: 0.1.0
---

# YouTube Shorts Scriptwriter

Turn a research brief (from the paper-research skill) or a topic into a
production-ready YouTube Shorts script for an aerial robotics tech channel.

## Inputs

- Preferred: a `research-<topic>.md` brief with grab points. Look for one in
  the outputs folder or ask the user to point to it.
- Fallback: if no brief exists, ask whether to run research first or write
  from general knowledge (flag that facts should be verified).

## Shorts Constraints

- **Length**: 45–58 seconds spoken (~120–150 words at a natural pace).
  Never exceed 60 s.
- **Hook**: first 1.5 s must earn the next 5 s. Lead with the strongest
  grab point — a number, a contradiction, or a "wait, what?" visual claim.
- **One idea per Short.** If the brief has 3 angles, write 3 separate scripts.
- **Retention beats**: a new visual or idea every 3–5 seconds.
- **End**: a payoff + loopable line or a question that drives comments.
  No long "like and subscribe" outros — 1 short CTA max (or none).

## Voice & Style

- Conversational, confident, zero fluff. Short sentences.
- Simplify jargon using the brief's Jargon Decoder; first use of a term gets
  a 3–6 word plain-language gloss.
- Numbers > adjectives. "2 cm accuracy" not "incredibly accurate".
- Stay truthful to the papers — no overclaiming. Mark any simplification
  that loses precision with a [SIMPLIFIED] note for the user.

## Output Format

Save as `script-<topic-slug>.md` in the outputs folder AND show in chat:

```markdown
# Script: <Title>
Target length: <sec> | Words: <n> | Source brief: <file>

## Hook options (pick one)
1. ...
2. ...
3. ...

## Script
[0:00] HOOK: "..."
[0:05] "..."
...
[0:50] PAYOFF/CTA: "..."

(Each line = one narration beat with timestamp, ~10-15 words.)

## Title options (3, under 70 chars)
## On-screen text suggestions (per beat, max 6 words each)
## Hashtags (5-8)
## Fact-check notes (claims + source paper for each)
```

## Handoff

Offer the next step: "Want the director + editing script for DaVinci?"
(the video-director skill consumes this script).
