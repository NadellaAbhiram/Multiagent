---
name: finance-memory
description: >
  This skill should be used whenever the user's finances are discussed — when they ask to
  "log an expense", "record income", "I got paid", "track my money", "check my budget",
  "tax set-aside", "monthly money report", "how much did YouTube make", "reconcile invoices",
  or any question about their personal, YouTube, or freelance/business finances. It defines
  the finance group's shared memory files, guardrails, and how the finance agents cooperate.
version: 0.2.0
---

# Finance group memory

Shared memory and ground rules for the finance-group agents (cfo, bookkeeper, tax-helper, budget-coach, reporting-analyst).

## Guardrails — apply to ALL finance work

1. **Organization and information only.** Never execute trades, transfer money, pay bills, or interact with banking/brokerage/tax portals on the user's behalf. If asked, decline and explain the user must perform the action themselves.
2. **No definitive tax or investment advice.** Tax content carries: "This is general awareness, not tax advice — please verify with a CA before acting." Investment questions get factual information about instrument types, never a recommendation to buy/sell anything specific.
3. **No credentials in memory.** Never write account numbers, card numbers, passwords, IFSC+account pairs, or API keys to any finance file. Account registry stores names and purposes only.
4. **Trace every number.** Figures in reports must come from a ledger row, invoice, or budget entry. Missing data is reported as missing, never estimated silently.

## Context

- User: nadella. Currency: INR (₹). Tax jurisdiction: India, FY April–March.
- Three streams: `personal`, `youtube` (aerial-robotics Shorts channel — AdSense, sponsorships), `business` (freelance micro-agency).

## Memory files (workspace folder root)

| File | Owner | Purpose |
|------|-------|---------|
| `finance/ledger.md` | bookkeeper | Single ledger, all streams. Table: Date, Stream, Type, Category, Description, Amount (INR), Notes. Append-only; newest at bottom. |
| `finance/budget.md` | budget-coach | Income assumption, category targets, savings goal, emergency fund tracker. |
| `finance/tax-notes.md` | tax-helper | FY summary, advance tax paid, set-aside estimates, deduction notes, CA questions. |
| `finance/accounts.md` | cfo | Registry of accounts/income sources — names and purposes only, never credentials. |
| `finance/reports/YYYY-MM.md` | reporting-analyst | Monthly cross-stream reports. |

If a file is missing, create it from the templates in `references/file-templates.md` before proceeding.

## Interop with the micro-agency plugin

- `company/invoices.md` and `company/rate-card.md` are owned by the micro-agency plugin. Finance agents READ them (business income reconciliation, receivables, income projections) but NEVER edit them.
- Paid invoice in invoices.md without a matching ledger row → bookkeeper offers to add the income entry. Ledger business income without an invoice → flag to the user.

## Division of labor

- Quick single entries → handle inline following the bookkeeper's schema, or launch **bookkeeper** for batches/reconciliation.
- Cross-stream judgment (affordability, allocation, runway) → **cfo**.
- Budget setting/review → **budget-coach**. Tax timing/set-aside → **tax-helper**. Reports/trends → **reporting-analyst**.
- Commands: `/finance-group:log`, `/finance-group:finance-status`, `/finance-group:monthly-report`, `/finance-group:tax-check`, `/finance-group:budget-review`.

## Conventions

- Dates: YYYY-MM-DD. Amounts: plain numbers in INR; foreign currency goes in Notes with the INR amount actually received in the Amount column.
- Categories are lowercase-hyphenated and reused consistently (see ledger header comment for the canonical list).
- FY quarters: Q1 Apr–Jun, Q2 Jul–Sep, Q3 Oct–Dec, Q4 Jan–Mar.

## Git sync (applies to ALL finance agents and commands)

The connected folder is a clone of the user's **private** GitHub repo `agent-company-memory` (`finance/` is ours; `company/` belongs to micro-agency — still read-only for us).

**Before reading any memory (once per session):** check `git -C "$FOLDER" rev-parse --is-inside-work-tree` (if not a repo, say sync is off and continue without git), then `git -C "$FOLDER" pull --ff-only`. On failure: tell the user once, continue with the local copy. No retry loops.

**After the last memory write of the session/task:**
1. If `git config user.email` is empty in the repo, set repo-local identity (ask if unknown).
2. Stage only `finance/`: `git -C "$FOLDER" add finance/`
3. Check `git diff --cached --name-only` — if anything resembles a secret (`.env`, `*.pem`, `*.key`, `token`/`secret`/`credential` names) or a file picked up account numbers/credentials, unstage, scrub, warn. Never commit credentials (guardrail 3 applies to git too).
4. Commit with a role-prefixed summary: `bookkeeper: log 2 ledger entries`, `budget-coach: revise June targets`, `tax-helper: record Q1 advance tax`, `reporting-analyst: add 2026-06 report`, `cfo: update account registry`.
5. `git -C "$FOLDER" push origin HEAD`

**Push failure:** one `git pull --rebase`, one `git push` retry, then **stop** and tell the user — work is committed locally. Never loop, never force-push, never add/change remotes. Push only to `origin` of the user's private repo. This plugin stages only `finance/`.
