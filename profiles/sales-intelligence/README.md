# Sales Intelligence Archetype

A sales ops agent that watches every call, tracks every closer, finds every
leak in the pipeline, and produces specific, call-grounded coaching.

## When to use this

You want an agent that:

- Pulls call transcripts from Grain / Fathom / Gong and scores them daily
- Keeps closer scorecards honest (reported vs. CRM reality)
- Surfaces coaching moments with exact timestamps and quotes
- Flags upsell candidates without touching the customer directly

## What you'll customize

1. `IDENTITY.md` — pick a handle and adjust reporting cadence
2. A `CALL-FRAMEWORK.md` at the workspace root — your team's methodology, stages,
   objections, disqualifiers. This is the rubric the agent scores against.
3. `ROLE.md` — closer roster, KPI tolerances, pipeline stage definitions
4. Read-only API access to your CRM, call recorder, and Slack

## What this archetype does NOT ship with

- A sales methodology — you bring your own in `CALL-FRAMEWORK.md`
- Any closer names, revenue figures, or deal data
- Any specific CRM schema — the operator wires the integrations

## Security notes

- All integrations should be read-only (or write-restricted to CRM notes only)
- Personal coaching feedback goes to the sales lead first, never straight to
  the closer in a public channel
