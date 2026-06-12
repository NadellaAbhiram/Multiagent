# Agent HQ — live pixel-office dashboard (portable bundle)

A pixel-art office where every Cowork agent is a character: working agents sit
at their desks (hover/tap shows the task), idle agents wander, get coffee and
play arcade. Three offices: Micro Agency, Aerial Shorts Studio, Finance Group.

## Quick start (fresh Windows PC)

1. Unzip this folder anywhere, e.g.  C:\AgentHQ
2. Edit  config.json :
   - "memoryRepo": path to your agent-company-memory clone
     (default %USERPROFILE%\agent-company-memory)
   - everything else works out of the box
3. Double-click  run.bat
   -> a console starts the watcher + local server and your browser opens
      http://localhost:8787/  — the badge flips from MOCK to LIVE as soon as
      real signals are found.

## Autostart (optional)

Double-click  install-autostart.bat  — creates a Startup shortcut (current
user, no admin) that runs the watcher hidden at sign-in.
Remove with  remove-autostart.bat .

## Where the "live" data comes from

watcher.ps1 regenerates agent-status.json every 5 s from, in priority order:
1. events.log         — agents self-report start/finish (see hooks\AGENT-STATUS-HOOK.md)
2. memory-file mtimes — fileMap in config.json maps repo paths -> agents
                        (e.g. finance/ledger.md -> bookkeeper)
3. git commits        — recent commits in the memory repo (auto-push layer);
                        commit subject becomes the task text
4. Cowork sessions    — recently-modified session files whose path contains an
                        agent token (sessionAgentTokens in config.json)

"working" decays to "idle" after staleMinutes (default 30) without fresh
signals, so nothing gets stuck.

## Phone access

Set "bindAll": true in config.json, restart, then open the http://<pc-ip>:8787
address printed in the console from a phone on the same Wi-Fi. Windows may show
a firewall prompt — allow private networks. The dashboard supports tap, pinch
zoom and drag pan.

## Customizing

- Add/rename agents or whole offices: edit the SYSTEMS array at the top of
  agent-hq.html (a new office room appears automatically), and add the ids to
  "agents" in config.json.
- Tune sensitivity: activeMinutes (how recent a signal must be) and
  staleMinutes (when working decays to idle) in config.json.
- The JSON schema (also in the HTML header comment):
  { "agents": { "<id>": { "status": "working|idle|waiting", "task": "..." } } }

## Files

agent-hq.html        the dashboard (single self-contained file)
watcher.ps1          signal watcher + tiny HTTP server (no admin needed)
config.json          all settings and signal mappings
run.bat              start everything + open browser
install-autostart.bat / remove-autostart.bat
hooks\report-status.ps1      self-report helper for agents
hooks\AGENT-STATUS-HOOK.md   paste-in snippet for your plugins
agent-status.sample.json     example of the status schema
