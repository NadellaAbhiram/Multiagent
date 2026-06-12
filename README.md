# Multiagent

My Claude plugins and live agent dashboard, synced across desktops.

## Contents

- `plugins/micro-agency/` - one-person AI content agency (CEO, biz-dev, SEO writer, translator, captioner, carousel designer, ops manager agents + /find-gigs, /proposal, /deliver, /invoice, /standup commands)
- `plugins/finance-group/` - personal finance agent team (bookkeeper, budget coach, tax helper, reporting analyst, CFO + /log, /budget-review, /monthly-report, /tax-check, /finance-status commands)
- `plugins/aerial-shorts-studio/` - YouTube Shorts pipeline for aerial robotics videos (/research, /script, /direct)
- `dist/` - packaged .plugin files (one-click install in Cowork: open the file and press Install)
- `AgentHQ-live/` - live agent status dashboard (open agent-hq.html; run.bat starts the watcher, see its README)

## Install on another desktop

**Cowork:** download the `.plugin` file from `dist/` and open it, or add this repo as a marketplace.

**Claude Code:**
```
/plugin marketplace add NadellaAbhiram/Multiagent
/plugin install micro-agency@multiagent
/plugin install finance-group@multiagent
/plugin install aerial-shorts-studio@multiagent
```

## AgentHQ dashboard

```
git clone https://github.com/NadellaAbhiram/Multiagent.git
cd Multiagent/AgentHQ-live
run.bat
```
See `AgentHQ-live/README.md` for autostart and hook setup.
