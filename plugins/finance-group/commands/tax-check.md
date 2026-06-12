---
description: Check tax position, set-aside estimate, and upcoming deadlines (India)
---

Run a tax-awareness check. Launch the **tax-helper** agent (finance-group plugin) to:

1. Pull FY-to-date income per stream from `finance/ledger.md` and billed/unpaid amounts from `company/invoices.md` (read-only).
2. Identify the next advance-tax instalment date and the cumulative target it implies.
3. Produce a set-aside estimate as a RANGE with assumptions shown, net of anything already paid per `finance/tax-notes.md`.
4. Update `finance/tax-notes.md` with the estimate and any new reminders or CA questions.

Present: next deadline, estimated range, amount currently reserved, gap. Always end with: "This is general awareness, not tax advice — please verify with a CA before acting." Never present a single definitive figure as the amount owed.


## Memory sync (git)

Follow the Git sync section of the finance-memory skill: `git pull --ff-only` before first memory read; after your last write to `finance/`, stage only `finance/`, verify no secrets/account numbers are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
