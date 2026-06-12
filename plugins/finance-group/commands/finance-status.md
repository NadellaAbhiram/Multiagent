---
description: Quick snapshot of finances across all three streams
allowed-tools: Read
---

Produce a quick financial status snapshot. Read `finance/ledger.md`, `finance/budget.md`, `finance/tax-notes.md`, and `company/invoices.md` (if present, read-only).

Show compactly:

1. **This month so far** — income, expenses, net per stream (personal / youtube / business) and total.
2. **Budget pulse** — top 2–3 personal categories by % of target consumed vs % of month elapsed.
3. **Receivables** — count and total of unpaid invoices from company/invoices.md.
4. **Next tax checkpoint** — nearest advance-tax due date and reserved-vs-estimated set-aside from tax-notes.md, with the standard "verify with a CA" caveat.

If any file is missing, list what's missing and offer to initialize it (finance-memory skill templates). Keep the whole answer under ~20 lines. Numbers only from files — never estimate.


## Memory sync (git)

Follow the Git sync section of the finance-memory skill: `git pull --ff-only` before first memory read; after your last write to `finance/`, stage only `finance/`, verify no secrets/account numbers are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
