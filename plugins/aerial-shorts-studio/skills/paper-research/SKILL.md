---
name: paper-research
description: >
  This skill should be used when the user asks to "research a topic",
  "fetch papers", "find papers on", "get grab points", "what's new in
  aerial robotics / drones / UAV sensors / drone communications /
  SLAM / path planning", or wants a study brief for a YouTube video topic.
version: 0.1.0
---

# Paper Research & Grab Points

Produce a research brief for a YouTube Shorts topic on aerial robotics
(drones, UAV sensors, communications, estimation, planning, swarms, etc.).

## Workflow

1. **Clarify the topic** only if it is genuinely ambiguous. Otherwise proceed.
2. **Search broadly** using WebSearch and web fetch:
   - arXiv (cs.RO, eess.SY, eess.SP) — primary source. Use the arXiv API:
     `http://export.arxiv.org/api/query?search_query=all:"<topic>"&sortBy=submittedDate&sortOrder=descending&max_results=15`
   - Semantic Scholar API: `https://api.semanticscholar.org/graph/v1/paper/search?query=<topic>&fields=title,abstract,year,citationCount,url,openAccessPdf&limit=15`
   - General web search for survey articles, manufacturer pages (DJI, Skydio,
     u-blox, Ouster, TDK InvenSense, etc.), and recent conference highlights
     (ICRA, IROS, RSS, CVPR).
3. **Select 4–8 papers/sources**: prefer recent (last 2–3 years), highly cited,
   or genuinely novel work. Mix one survey + several specific papers.
4. **Read abstracts** (and PDFs where accessible) and extract grab points.

## Grab Points

A grab point is a fact or idea that can hook a Shorts viewer in under 5 seconds.
For each source, extract 2–4 grab points. Good grab points are:

- **Concrete numbers**: "localizes within 2 cm without GPS", "1.3 ms latency"
- **Surprising contrasts**: "uses an insect-eye camera instead of LiDAR"
- **Capability firsts**: "first drone swarm to fly through a forest autonomously"
- **Misconception busters**: "GPS doesn't work how you think indoors"
- **Visualizable claims**: things that can be shown, not just said

Avoid: vague claims ("improves performance"), unverifiable hype, and methods
detail with no viewer payoff.

## Output Format

Save the brief as a markdown file `research-<topic-slug>.md` in the outputs
folder AND summarize in chat. Structure:

```markdown
# Research Brief: <Topic>
Date: <date>

## TL;DR (3 sentences)

## Sources
### 1. <Paper title> (<year>, <venue/arXiv id>)
- Link:
- One-line summary:
- Grab points:
  - GP1 ...
  - GP2 ...
- Visual potential: <what could be shown on screen>

## Top 5 Grab Points Overall (ranked by hook strength)

## Suggested Shorts Angles (2–3 one-line video premises)

## Jargon Decoder (terms the script must simplify)
```

## Handoff

End by offering the next step: "Want me to turn this into a Shorts script?"
(the shorts-scriptwriter skill consumes this brief).
