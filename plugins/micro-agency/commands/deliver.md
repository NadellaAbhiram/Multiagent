---
description: Deliver a client order via the right specialist agent
argument-hint: [service + brief, e.g. "captions for attached transcript, 8 min video"]
---

Deliver this client order: $ARGUMENTS

1. Identify the service and route to the specialist agent:
   - translation → translator
   - carousel / Instagram design → carousel-designer
   - captions / subtitles / SRT → captioner
   - SEO audit / keywords / SEO post → seo-writer
   If ambiguous or multi-service, launch the ceo agent first to split it into work orders, then run each specialist in order.
2. Each specialist follows the service-delivery skill and its reference file: intake → produce → QA → package with a delivery note.
3. Save all deliverables to the outputs folder (and `company/deliveries/<client>/` if a folder is connected) and present the files to the user.
4. Update `company/pipeline.md` stage to delivered, then offer /micro-agency:invoice.


## Memory sync (git)

The connected folder is a clone of the user's private `agent-company-memory` repo. Follow the memory-git-sync skill: `git pull --ff-only` before first memory read; after your last write to `company/`, stage only `company/`, verify no secrets are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
