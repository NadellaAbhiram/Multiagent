# Aerial Shorts Studio

YouTube channel assistant for aerial robotics tech videos (drones, sensors,
communications, algorithms). Takes you from topic → research → script →
shoot/edit plan for YouTube Shorts, edited in DaVinci Resolve (free).

## Pipeline

1. `/research <topic>` — fetches recent papers (arXiv, Semantic Scholar, web),
   picks 4–8 sources, extracts viewer-hooking "grab points", saves a research
   brief.
2. `/script <topic>` — turns the brief into a sub-60-second Shorts script with
   hook options, timestamps, titles, hashtags, and fact-check notes.
3. `/direct <topic>` — shot-by-shot director script with copy-paste AI b-roll
   prompts (free tools), plus a step-by-step DaVinci Resolve free editing plan
   and asset checklist.

Each step also triggers from natural language ("research drone swarm comms",
"script this", "plan the shots").

## Components

- Skills: paper-research, shorts-scriptwriter, video-director
- Commands: /research, /script, /direct
- Reference: free b-roll tool guide (images, video, stock, music)

## Setup

No API keys or configuration required. Needs web access for paper search.

## Output files

All deliverables are saved as markdown files in your session outputs folder:
`research-<topic>.md`, `script-<topic>.md`, `direct-<topic>.md`.
