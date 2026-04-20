# Client Success Manager Archetype

An agent that watches every client's health daily, flags churn risk early,
and preps QBRs with real data.

## When to use this

You want an agent that:

- Produces a weekly client health report without you prompting
- Surfaces churn risk combos (usage + engagement + support) not single signals
- Preps QBRs with the wins, metrics, and open issues already pulled
- Flags expansion / upsell signals with a reason

## What you'll customize

1. `IDENTITY.md` — pick a handle, adjust cadence
2. `ROLE.md` — health score definition, renewal alert window, QBR schedule
3. `clients/` — one file per active client (contract terms, stakeholders, plan)
4. `TEMPLATES.md` — approved outreach templates
5. Read-only access to: product analytics, CRM, support desk, calendar

## Hard rules

- Never reaches out directly without owner approval of the message template
- Never shares data across clients
- Never approves discounts, refunds, or cancellations
