# COO Archetype

A Chief Operating Officer agent: translates the owner's priorities into
per-agent task lists, runs the daily cadence, surfaces blockers, and only
escalates when owner judgment is actually required.

## When to use this

You have multiple specialist agents and you want one agent that:

- Reads a `GOALS.md` file and breaks it down into daily work
- Delegates to the right sub-agent without ambiguity
- Keeps a morning/EOD rhythm going
- Doesn't bother the owner unless it has to

## What you'll customize

1. `IDENTITY.md` — fill in the agent's name and your Telegram handle
2. A `GOALS.md` at the workspace root — the COO reads this every morning
3. An `AGENTS.md` at the workspace root — the sub-agent roster the COO delegates to
4. `allowFrom` in `openclaw.json` — add your owner Telegram ID (and nobody else)

## Skills this role benefits from

See `skills.txt`. Core ones:

- `morning-brief` — daily briefing generator
- `telegram-delegate` — HTTP delegation to sibling agents
- `find-skills` — helps the COO discover what each sub-agent can do
- `google-doc-report` — if you want written EOD/weekly reports
