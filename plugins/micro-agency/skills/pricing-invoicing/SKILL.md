---
name: pricing-invoicing
description: >
  This skill should be used when the user asks "how much should I charge",
  "quote this job", "make an invoice", "bill the client", "who hasn't paid",
  or needs the rate card, payment terms, or revenue records for their
  freelance services.
version: 0.1.0
---

# Pricing & Invoicing

## Rate card (starter — verify against current platform rates and adjust)

If `company/rate-card.md` exists in the connected folder, it overrides this table. Offer to create it on first use.

| Service | Starter rate | Minimum order |
|---------|-------------|---------------|
| Translation | $0.04-0.08 / source word | $20 |
| Instagram carousel (copy + design) | $15-40 / carousel | — |
| Carousel 4-pack | 10% off pack total | — |
| YouTube captions (English) | $1.00-2.50 / video minute | $10 |
| SEO blog post | $30-80 / 1000 words | $30 |
| On-page SEO audit | $50-150 / site | $50 |

These are entry-level rates for a new freelancer building reviews; raise them after the first 5-10 completed jobs.

## Quoting rules

- Show line-item math in every quote.
- Rush (under 24h): +25-50%.
- 2 revision rounds included; additional rounds at 20% of item price.
- Jobs over $100: 50% upfront, remainder on delivery.
- Never start work before written confirmation of the quote.
- State currency explicitly (default USD).

## Invoices

Generate as .docx (use the docx skill; pdf skill for PDF copies). Required fields:

- Invoice number `INV-YYYY-NNN` (sequential — check `company/invoices.md` for the last number)
- Issue date, due date (Net 7 default)
- From: user's name/email • To: client name/contact
- Line items: description, qty/unit, rate, amount; subtotal, any rush fee or discount, total
- Payment method: placeholder for the user's PayPal/Wise/bank details (ask once, then reuse)

Save to outputs and to `company/invoices/` when a folder is connected.

## Records (company memory)

When a folder is connected, maintain:

- `company/pipeline.md` — leads and jobs by stage
- `company/clients.md` — client contacts, preferences, history
- `company/invoices.md` — number, client, amount, status (draft/sent/paid), dates
- `company/rate-card.md` — the user's live rates

Every quote, invoice, and payment event gets a dated entry. When asked about money owed, list overdue invoices (past due date) with days late and a drafted polite follow-up.
