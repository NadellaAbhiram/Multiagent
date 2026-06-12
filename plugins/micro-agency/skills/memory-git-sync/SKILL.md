---
name: memory-git-sync
description: >
  Git sync protocol for micro-agency company memory. Use at the start and end of ANY session
  or agent task that reads or writes company memory (company/pipeline.md, clients.md,
  invoices.md, rate-card.md, invoices/). Triggers: updating the pipeline, logging or sending
  an invoice, proposals, client notes, standup, or any company/ file access.
version: 0.2.0
---

# Company memory git sync

The connected folder is a clone of the user's **private** GitHub repo `agent-company-memory` (shared with the finance-group plugin: `company/` is ours, `finance/` is theirs). Sync via git so every device sees the same memory.

## Before reading memory (once per session)

1. Check it's a repo: `git -C "$FOLDER" rev-parse --is-inside-work-tree`. If not, tell the user sync is off (folder isn't the clone) and continue without git.
2. `git -C "$FOLDER" pull --ff-only`. On failure (offline/diverged): tell the user once, continue with the local copy. No retry loops.

## After modifying memory (after the last write of the session/task)

1. If `git -C "$FOLDER" config user.email` is empty, set repo-local identity (ask the user if unknown).
2. Stage only our paths: `git -C "$FOLDER" add company/`
3. Inspect `git diff --cached --name-only`: if anything resembles a secret (`.env`, `*.pem`, `*.key`, names with `token`/`secret`/`credential`) or you wrote payment credentials/account numbers into a file, unstage, scrub, and warn the user. Never commit credentials.
4. Commit with a role-prefixed summary, e.g. `ops-manager: log INV-2026-007 for Acme (₹24,000)`, `ceo: move Beta Corp to delivered`, `biz-dev: add 3 leads to pipeline`.
5. `git -C "$FOLDER" push origin HEAD`

## Push failure

One `git pull --rebase`, one `git push` retry. Still failing or conflicted? **Stop.** Tell the user what happened and that the work is committed locally. Never loop, never force-push, never add/change remotes.

## Hard rules

- Push only to the existing `origin` of the user's private repo.
- This plugin stages only `company/` — never `finance/` or anything else.
- One commit per session/task preferred; batch related edits.
