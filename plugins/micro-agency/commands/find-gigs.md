---
description: Find and qualify freelance gigs for a service or niche
argument-hint: [service or niche, e.g. "hindi-english translation"]
---

Run a prospecting session using the biz-dev agent for: $ARGUMENTS (if empty, cover all four services: translation, Instagram carousels, YouTube captions, SEO).

1. Launch the biz-dev agent. It must search the web for CURRENT, real opportunities — live job postings with URLs, plus direct-outreach candidates (businesses with weak Instagram presence, channels without proper captions, sites with SEO gaps). No invented or remembered listings.
2. Require qualification per the gig-prospecting skill: fit score 1-5, estimated value, red-flag check.
3. Present the shortlist table and the top pick. Log leads to `company/pipeline.md` if a folder is connected.
4. Offer to draft proposals for the top 1-3 picks via /micro-agency:proposal.


## Memory sync (git)

The connected folder is a clone of the user's private `agent-company-memory` repo. Follow the memory-git-sync skill: `git pull --ff-only` before first memory read; after your last write to `company/`, stage only `company/`, verify no secrets are staged, commit `"<role>: <short summary>"`, and push. If push fails: one `pull --rebase` + one retry, then stop and tell the user (work stays committed locally). Never force-push.
