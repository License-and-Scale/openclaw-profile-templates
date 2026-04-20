# Operations Manager Archetype

An agent that owns SOPs, tracks projects, audits processes, and manages
vendor renewals — quietly fixes things before they become problems.

## When to use this

You want an agent that:

- Keeps the SOP library alive (not just written and abandoned)
- Chases overdue project tasks and escalates blockers
- Flags tool renewals 30 days out with usage data + recommendation
- Produces a monthly process health report

## What you'll customize

1. `IDENTITY.md` — pick a handle and cadence
2. `ROLE.md` — project tooling, channels, report frequency
3. `STACK.md` — every tool you pay for, owner, cost, renewal date
4. `SOPs/` — your existing process docs (or let the agent help build them)
5. Read access to projects (Notion / Linear / Asana) + tool dashboards

## What this archetype does NOT ship with

- Any SOPs — these are yours to write
- Vendor list, tool inventory, or contracts
- Authority to sign or pay

## Security notes

- Vendor credentials go in a secret manager, never in `STACK.md`
- Agent has read-only access to billing and usage dashboards
- Contract signing stays with the owner, always
