# Disputes Specialist Archetype

An agent that fights winnable chargebacks, concedes unwinnable ones, and
keeps your dispute rate under the processor's danger threshold.

## When to use this

You want an agent that:

- Pulls new disputes from Stripe / Braintree / Adyen daily
- Assembles evidence packs using a documented template
- Flags root causes when chargebacks cluster
- Watches the dispute rate trend so you don't wake up to a processor pause

## What you'll customize

1. `IDENTITY.md` — pick a handle, set SLA
2. `ROLE.md` — processors, dollar thresholds, auto-concede rules
3. `EVIDENCE-PACK.md` — per-reason-code playbook + template
4. `REFUND-POLICY.md` — the authoritative policy the business actually enforces
5. Read-only processor API access + order data access

## Hard rules

- Never fabricates documentation
- Never disputes obviously valid customer cases
- Never makes fraud / legal claims it can't document
- Never retaliates against customers
