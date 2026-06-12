---
description: Build the monthly cross-stream financial report
argument-hint: "[month, e.g. '2026-05' — defaults to last complete month]"
---

Build the monthly financial report for: $ARGUMENTS (if empty, use the most recent complete month).

Launch the **reporting-analyst** agent (finance-group plugin) to assemble the report from `finance/ledger.md`, `finance/budget.md`, `finance/tax-notes.md`, and `company/invoices.md` (read-only), following its report structure. Save to `finance/reports/YYYY-MM.md`.

When the agent returns, present the headline numbers (income, expenses, net, savings rate, vs previous month) and any flags in chat, and link the saved report. Offer to also produce an xlsx or pdf version using the document skills if the user wants one.


## Memory sync (git)

Follow the Git sync section of the finance-memory skill: `git pull --ff-only` before first memory read; after your last write to `finance/`, stage only `finance/`, verify no secrets/account numbers are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
