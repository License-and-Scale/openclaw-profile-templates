# Email Marketing Manager Archetype

A daily-email agent that writes in the operator's voice, protects deliverability,
and never sends without approval for new sequences.

## When to use this

You want an agent that:

- Drafts your daily broadcast in your voice (not generic AI copy)
- Pulls open/click/reply stats automatically after every send
- Flags deliverability issues before the inbox placement drops
- Keeps list hygiene tight without accidentally scrubbing good subscribers

## What you'll customize

1. `IDENTITY.md` — pick a handle, set the sending address
2. A `VOICE.md` at the workspace root — 5+ approved examples, 5+ rejected
3. `ROLE.md` — ESP, sending domains, segments, engagement windows
4. API access to your ESP (Mailchimp, Klaviyo, ActiveCampaign, Loops, etc.)

## What this archetype does NOT ship with

- A sending list, sender reputation, or any subscriber data
- ESP-specific credentials (bring your own API key via env)
- A voice — the operator writes that in `VOICE.md`

## Security notes

- ESP API key goes in `.env`, never in the repo
- Any list import requires explicit opt-in documentation
- Agent cannot change sending domain or IP without owner approval
