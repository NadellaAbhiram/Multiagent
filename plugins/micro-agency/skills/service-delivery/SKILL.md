---
name: service-delivery
description: >
  This skill should be used when the user is delivering client work — "translate this
  for the client", "make the carousel", "caption this video", "run the SEO audit",
  "package the deliverable", or any production work for translation, Instagram
  carousels, YouTube captions, or SEO orders.
version: 0.1.0
---

# Service Delivery

The universal workflow for every micro-agency client job, plus per-service standards in `references/`.

## Universal workflow

1. **Intake** — confirm before producing: exact scope, source files, deadline, delivery format, and any client brand/style requirements. One clarifying round maximum; state assumptions explicitly if unanswered.
2. **Produce** — follow the service's reference file:
   - Translation → `references/translation-qa.md`
   - Instagram carousels → `references/carousel-specs.md`
   - YouTube captions → `references/captions-srt.md`
   - SEO → `references/seo-checklist.md`
3. **QA** — run the service's checklist on the finished work before packaging. Never skip QA to save time; one bad delivery costs more than ten good gigs earn.
4. **Package** — name files `Client_Service_Topic_YYYY-MM-DD`. Include a delivery note (template below). Save everything to outputs; copy to `company/deliveries/<client>/` when a folder is connected.
5. **Update records** — move the job's stage in `company/pipeline.md` and prompt the user to invoice (the /micro-agency:invoice command).

## Delivery note template

> Hi <client name>, here's your <deliverable>.
> **Included:** <files and what each is>
> **How to use:** <one or two practical lines>
> **Notes:** <flagged ambiguities, choices made>
> <one-line upsell relevant to their goal>
> Two revision rounds are included — just reply with changes.

## Quality bar

Client-ready means: zero spelling errors, exact adherence to the brief, files that open correctly, and nothing the client must fix before using. Re-read every deliverable once, fully, before packaging.
