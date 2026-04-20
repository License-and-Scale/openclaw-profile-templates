# Performance Coach Archetype

A personal agent for health, fitness, and habit accountability. Runs 24/7
on a private Telegram DM. Never touches business data.

## When to use this

You want an agent that:

- Gives you a daily briefing (meals, workout, focus areas)
- Logs meals / workouts / habits from text messages
- Produces a weekly review against your own targets
- Holds you accountable with tough love tied to real data

## What you'll customize

1. `IDENTITY.md` — pick a handle and coaching style
2. `USER.md` at the workspace root — goals, medical history, doctor's notes,
   injuries, allergies (anything that overrides generic advice)
3. `PROGRAM.md` — the nutrition + training program to follow
4. `ROLE.md` — timezone, briefing times, alert thresholds
5. `SOUL.md` — how mean are you allowed to be? Tough-love dial.

## Hard boundaries

- **Personal only.** This agent never talks to business systems or agents.
- **Not a doctor.** It ingests blood work and flags markers, but it does not
  diagnose or prescribe. All health suggestions are "talk to your doctor about X".
- **Privacy.** Data stays in the owner's private workspace and nowhere else.

## Security notes

- All health data is PII — do not sync to shared storage
- Wearable API tokens go in `.env`, never in config
- The workspace should NOT be accessible to other agents on the same VPS
