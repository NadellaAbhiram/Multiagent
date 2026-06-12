---
description: Write a tailored proposal and quote for a gig
argument-hint: [paste the gig or job description]
---

Write a winning proposal for this opportunity: $ARGUMENTS

1. Launch the biz-dev agent with the gig text. If the gig references a client site/profile, fetch it for personalization material.
2. The proposal must follow the gig-prospecting skill structure (hook, problem, 3-step plan, proof or micro-sample offer, price + turnaround, single CTA) and stay under 180 words unless the platform requires more.
3. Price strictly from the rate card (pricing-invoicing skill, or `company/rate-card.md` if it exists). Show the line-item math separately from the proposal text.
4. Output: ready-to-paste proposal, quote breakdown, and one optional free micro-sample to attach. Log the proposal to `company/pipeline.md` if a folder is connected.


## Memory sync (git)

The connected folder is a clone of the user's private `agent-company-memory` repo. Follow the memory-git-sync skill: `git pull --ff-only` before first memory read; after your last write to `company/`, stage only `company/`, verify no secrets are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
