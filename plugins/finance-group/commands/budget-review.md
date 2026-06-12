---
description: Review spending vs budget, or set up a new monthly budget
argument-hint: "[optional: 'setup' to build a new budget, or a month to review]"
---

Budget work requested: $ARGUMENTS

If $ARGUMENTS contains "setup" or `finance/budget.md` does not exist: launch the **budget-coach** agent (finance-group plugin) to build a budget from ledger history (conservative income floor = trailing 3-month minimum of net income; propose category targets from 3-month averages; confirm with the user before writing `finance/budget.md`).

Otherwise: launch the **budget-coach** agent to review the specified month (default: current month) — per-category target vs actual vs run-rate, savings goal progress, emergency fund status. Constructive tone: what's on track first, then at most two concrete suggestions.

Never recommend specific investment products; never move money.


## Memory sync (git)

Follow the Git sync section of the finance-memory skill: `git pull --ff-only` before first memory read; after your last write to `finance/`, stage only `finance/`, verify no secrets/account numbers are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
