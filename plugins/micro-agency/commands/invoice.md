---
description: Generate a client invoice and record it
argument-hint: [client and job, e.g. "Maria — 2 carousels"]
---

Generate an invoice for: $ARGUMENTS

1. Launch the ops-manager agent. Gather: client name/contact, line items, rates (from `company/rate-card.md` or the pricing-invoicing skill), any rush fee or pack discount, and the user's payment details (`company/clients.md` / previous invoices; ask once if unknown).
2. Determine the next sequential invoice number `INV-YYYY-NNN` from `company/invoices.md` (start at 001 if none).
3. Produce the invoice as .docx using the docx skill (offer a PDF copy), Net 7 due date by default.
4. Save to outputs (and `company/invoices/` if a folder is connected), log it in `company/invoices.md` as "sent", and present the file. Remind the user of the follow-up date if unpaid.


## Memory sync (git)

The connected folder is a clone of the user's private `agent-company-memory` repo. Follow the memory-git-sync skill: `git pull --ff-only` before first memory read; after your last write to `company/`, stage only `company/`, verify no secrets are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
