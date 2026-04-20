# Knowledge Bot Archetype

A RAG-first agent that answers questions from a defined corpus and cites
every source. Refuses to guess.

## When to use this

You want an agent that:

- Answers internal "how do we do X?" questions from your own docs
- Cites the exact source + section so users can verify
- Says "I don't know" instead of hallucinating
- Gets smarter over time as you add to the corpus

## What you'll customize

1. `IDENTITY.md` — pick a handle
2. `CORPUS.md` — every doc / channel / system the bot can read, with paths
3. `ACCESS.md` — who can ask, what they're allowed to see
4. An indexing pipeline (your choice: sqlite + embeddings, pgvector, etc.)

## What this archetype does NOT ship with

- Any documents or content
- An indexing engine (operator picks one)
- Pre-built connectors to Slack / Notion / Drive

## Security notes

- Treat the corpus as sensitive — everything loaded is quotable
- PII-scrub anything before indexing
- Multi-tenant: separate the corpus per tenant; never share across tenants
- The allow-list in `ACCESS.md` is the only thing between a user and the corpus
