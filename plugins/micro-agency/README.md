# micro-agency

A multi-agent freelance services company that runs inside Claude Cowork. It finds gigs, writes proposals, delivers four services — translation, Instagram carousels, YouTube captions (English), and SEO — then quotes, invoices, and keeps the books.

## The team (agents)

| Agent | Role | Model | Why this model |
|-------|------|-------|----------------|
| ceo | Prioritizes, plans, splits multi-service jobs into work orders | opus | Low-volume, highest-leverage business decisions |
| biz-dev | Finds gigs, qualifies leads, writes proposals | opus | Proposals win or lose revenue; persuasion quality matters most |
| translator | Translation production + QA | opus | Translation nuance IS the product |
| carousel-designer | Instagram carousel copy + visuals | sonnet | Strong creative quality at frequent-use cost |
| seo-writer | Audits, keyword research, SEO posts | sonnet | Solid long-form writing and analysis, runs often |
| captioner | SRT/VTT caption production | haiku | Rule-driven, high-volume formatting work |
| ops-manager | Quotes, invoices, records, payment chasing | haiku | Structured, deterministic tasks |

## Commands

- `/micro-agency:standup` — CEO reviews the pipeline and sets today's top 3 actions
- `/micro-agency:find-gigs [service or niche]` — live web prospecting with qualified shortlist
- `/micro-agency:proposal [gig description]` — tailored proposal + rate-card quote
- `/micro-agency:deliver [service + brief]` — routes the order to the right specialist, full QA'd delivery
- `/micro-agency:invoice [client and job]` — sequential-numbered .docx invoice, logged

## Skills (shared company knowledge)

- **gig-prospecting** — service catalog, platforms, qualification rules, proposal structure
- **service-delivery** — universal intake→produce→QA→package workflow, plus per-service standards (carousel specs, SRT rules, translation QA, SEO checklists) in references
- **pricing-invoicing** — starter rate card, quoting rules, invoice format, company records

## Setup

1. Install the plugin.
2. Connect a workspace folder — the company keeps its memory there: `company/pipeline.md`, `company/clients.md`, `company/invoices.md`, `company/rate-card.md`.
3. Start with `/micro-agency:standup` or jump straight to `/micro-agency:find-gigs`.

No environment variables or external servers required. The starter rate card is intentionally entry-level — edit `company/rate-card.md` as reviews come in.

## Typical day

`standup` → `find-gigs translation` → `proposal <best gig>` → client says yes → `deliver` → `invoice`.

## v0.2.0 — synced memory

Company memory now lives in your private `agent-company-memory` GitHub repo (the connected folder must be a clone of it). Agents pull before reading and autonomously commit + push after writing (see the memory-git-sync skill). Push failures are reported, never retried in a loop.
