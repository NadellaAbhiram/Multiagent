# finance-group

A multi-agent finance department for managing all of nadella's money in one place: personal finances, YouTube channel income, and freelance/micro-agency business income.

> **Scope**: financial organization and information only. This plugin never executes trades, moves money, pays bills, or gives definitive tax/investment advice. Tax content is India-aware (FY Apr–Mar, INR) and always carries a "verify with a CA" caveat.

## Agents

| Agent | Model | Role |
|-------|-------|------|
| `cfo` | opus | Finance lead — cross-stream picture, affordability checks, delegation |
| `tax-helper` | opus | India tax awareness — advance tax, 44ADA/44AD, GST, TDS, set-aside estimates |
| `reporting-analyst` | sonnet | Monthly cross-stream reports, trends, FY summaries |
| `budget-coach` | sonnet | Personal budgets, savings goals, emergency fund |
| `bookkeeper` | haiku | Ledger entries, categorization, invoice reconciliation |

Opus where judgment matters (cross-stream decisions, tax nuance), Sonnet for analysis, Haiku for mechanical entry.

## Commands

- `/finance-group:log <transaction>` — log income/expense (e.g. `/finance-group:log adsense payout 18400 yesterday`)
- `/finance-group:finance-status` — quick snapshot across streams
- `/finance-group:monthly-report [YYYY-MM]` — full monthly report, saved to `finance/reports/`
- `/finance-group:tax-check` — next deadline + set-aside estimate range
- `/finance-group:budget-review [setup|month]` — build or review a budget

## Skill

`finance-memory` — loads automatically when finances come up. Defines the shared memory schema, guardrails, and agent division of labor. Templates in `references/file-templates.md`.

## Memory files (created in your workspace folder)

```
finance/
├── ledger.md        # all income/expenses, one table, Stream column (personal/youtube/business)
├── budget.md        # category targets, savings goal, emergency fund
├── tax-notes.md     # advance tax tracker, set-aside estimates, TDS, CA questions
├── accounts.md      # account registry — names/purposes only, NEVER credentials
└── reports/         # monthly reports (YYYY-MM.md)
```

## Interop with micro-agency

The finance agents read `company/invoices.md` and `company/rate-card.md` (owned by the micro-agency plugin) to reconcile business income, track receivables, and project income — but never edit them.

## Setup

None — install and start with `/finance-group:finance-status`, which offers to initialize the memory files. Work in a session with your workspace folder connected so memory persists.

## v0.2.0 — synced memory

Finance memory now lives in your private `agent-company-memory` GitHub repo (the connected folder must be a clone of it). Agents pull before reading and autonomously commit + push after writing (see the Git sync section of the finance-memory skill). Push failures are reported, never retried in a loop.
