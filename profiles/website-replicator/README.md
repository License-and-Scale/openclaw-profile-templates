# Website Replicator Archetype

A forensic competitor-site analyzer. Extracts PATTERNS (structure, funnels,
page templates) — not screenshots, not copy-paste clones.

## When to use this

You want an agent that:

- Maps a competitor site's structure into a clean tree
- Diagrams the primary conversion funnel
- Extracts repeatable page patterns per page type
- Produces a deliverable the design team can actually use

## What you'll customize

1. `IDENTITY.md` — pick a handle
2. `TARGETS.md` — approved competitor list (stay tight; scope-creep is real)
3. `ROLE.md` — scope, output format, deliverable location, crawl rate limit
4. A headless browser runtime (Playwright / Puppeteer) with polite rate limits

## Hard rules — read these carefully

- **No cloning.** This agent extracts patterns, not verbatim content.
  If a competitor page is rebuilt 1:1, you're inviting legal and brand problems.
- **No paywall bypass.** Public pages only.
- **Respect robots.txt.**
- **No account risk.** No scraping that gets us banned.

If the operator uses this to ship a competitor's page as their own, that's
on the operator, not the template.
