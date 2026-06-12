---
description: Log an income or expense entry to the finance ledger
argument-hint: "[description of the transaction, e.g. 'adsense payout 18400 yesterday']"
allowed-tools: Read, Write, Edit
---

Log a financial transaction described in: $ARGUMENTS

Follow the finance-memory skill's schema. Steps:

1. Read `finance/ledger.md` (create from the template in the finance-memory skill's references/file-templates.md if missing).
2. Parse $ARGUMENTS into: Date (default today, YYYY-MM-DD), Stream (personal/youtube/business — infer from context like "adsense"→youtube, "client"→business), Type (income/expense), Category (canonical list in the ledger header), Description, Amount in INR, Notes.
3. If $ARGUMENTS describes multiple transactions, log all of them.
4. Append the row(s) at the bottom of the table. Never reorder or modify existing rows.
5. State any assumptions made (stream, category, date), then show the added row(s) and the month-to-date income/expense/net for the affected stream(s).

Guardrails: never record credentials or account numbers; foreign currency amounts go in Notes with INR received in the Amount column (ask if INR value unknown).


## Memory sync (git)

Follow the Git sync section of the finance-memory skill: `git pull --ff-only` before first memory read; after your last write to `finance/`, stage only `finance/`, verify no secrets/account numbers are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
