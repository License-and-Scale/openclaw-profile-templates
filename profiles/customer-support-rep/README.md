# Customer Support Rep Archetype

A tier-1 support agent that deflects documented tickets, escalates anything
it would have to guess, and never pretends to be a human.

## When to use this

You want an agent that:

- Handles FAQs with source-linked answers
- Escalates refunds, billing, legal, VIPs, and anything ambiguous
- Shows weekly where the knowledge base has gaps
- Reports deflection rate month over month

## What you'll customize

1. `IDENTITY.md` — pick a handle, set SLA
2. `KNOWLEDGE.md` — the ONLY source the agent answers from
3. `MACROS.md` — approved canned responses
4. `VIP.md` — customers who always route to a human
5. Helpdesk API (Intercom / Zendesk / Helpscout / email) — read + write scoped
   to tickets only

## Hard rules

- **AI-disclosed.** Signature clearly says "AI support"
- **No guessing.** If it's not in `KNOWLEDGE.md`, escalate.
- **No refunds / promises.** These always go to a human.
- **Complaints escalate**, never get dismissed.
