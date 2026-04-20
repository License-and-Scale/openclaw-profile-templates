# Webinar Operator Archetype

An agent that runs your webinar funnel end-to-end: registration, reminders,
live-event monitoring, replay sequences, and attribution.

## When to use this

You want an agent that:

- Fires the reminder cadence on time without you thinking about it
- Monitors live-event health (head count, drop-offs, tech issues)
- Runs the replay funnel for no-shows within 24h
- Tracks conversion by source segment

## What you'll customize

1. `IDENTITY.md` — pick a handle
2. `ROLE.md` — webinar platform, ESP, reminder cadence, attribution stack
3. `WEBINARS.md` — active webinars schedule
4. `SEQUENCES.md` — approved reminder + replay copy
5. Platform + ESP API credentials (in `.env`)

## What this archetype does NOT ship with

- Any webinar copy, offer, or sales script
- Platform-specific integrations — operator wires them
- Attendee data or historical campaigns
