---
description: CEO standup — review the pipeline and set today's priorities
allowed-tools: Read, Write, Edit, Glob, Agent
---

Run a company standup using the ceo agent.

1. If a workspace folder is connected, read `company/pipeline.md`, `company/invoices.md`, and `company/clients.md` (create any that are missing with empty templates). If no folder is connected, ask the user to connect one so the company keeps memory between sessions, then proceed with what is known from the conversation.
2. Launch the ceo agent with the current pipeline state. It returns: today's top 3 actions, a pipeline summary table, work orders for specialists (if any), and risks/asks.
3. Present the CEO's plan to the user and offer to execute the first action immediately (e.g. run /micro-agency:find-gigs, or a delivery via /micro-agency:deliver).


## Memory sync (git)

The connected folder is a clone of the user's private `agent-company-memory` repo. Follow the memory-git-sync skill: `git pull --ff-only` before first memory read; after your last write to `company/`, stage only `company/`, verify no secrets are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
