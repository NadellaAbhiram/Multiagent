# Plugin status hook — make agents self-report (best signal)

The watcher already infers activity from memory-file changes, git commits and
Cowork session files. For exact, real-time status, teach each plugin's agents
to self-report. Add the snippet below to each plugin's CLAUDE.md (or the
relevant agent/skill .md) on the machine running the agents.

## Snippet to paste (adjust C:\AgentHQ to your install folder)

```
## Status reporting (Agent HQ dashboard)
When you BEGIN a task, run this shell command (replace agent id + task):
  powershell -NoProfile -ExecutionPolicy Bypass -File "C:\AgentHQ\hooks\report-status.ps1" -Agent <your-agent-id> -Status working -Task "<one line: what you are doing>"
When you FINISH, run:
  powershell -NoProfile -ExecutionPolicy Bypass -File "C:\AgentHQ\hooks\report-status.ps1" -Agent <your-agent-id> -Status idle
If you are blocked waiting on the user, use -Status waiting.
```

## Agent ids the dashboard knows

micro-agency:         ceo, biz-dev, translator, carousel-designer, seo-writer, captioner, ops-manager
aerial-shorts-studio: research, script, direct
finance-group:        cfo, tax-helper, reporting-analyst, budget-coach, bookkeeper

## How it works

report-status.ps1 appends one line to events.log next to the watcher:
  2026-06-11T18:00:00.000+05:30|seo-writer|working|Drafting blog post
The watcher treats self-reports as the strongest signal; entries older than
staleMinutes (config.json, default 30) decay back to idle automatically, so a
crashed agent never stays "working" forever.

No PowerShell available in the agent's shell? Appending the line directly to
events.log with any tool works just as well — the format is:
  <ISO-8601 timestamp>|<agent-id>|<working|idle|waiting>|<task text>
