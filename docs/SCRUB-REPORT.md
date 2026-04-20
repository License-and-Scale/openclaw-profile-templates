# Scrub Report

These templates were distilled from a production OpenClaw agent fleet. The list
below documents what was intentionally **removed** during the distillation, so
future users understand why the templates are thin and know what *not* to
re-introduce if they want to keep the repo publishable.

## Removed from every file

### Personal identifiers
- Operator names (first names, surnames, handles)
- Team member names in any role
- Personal Telegram user IDs and chat IDs
- Phone numbers
- Email addresses
- Timezones tied to a specific person's schedule

### Infrastructure identifiers
- VPS hostnames (Tailscale `*.ts.net`, cloud provider hostnames)
- Specific port numbers (replaced with `${OPENCLAW_GATEWAY_PORT}`)
- Gateway tokens (replaced with `${OPENCLAW_GATEWAY_TOKEN}`)
- API keys of every kind (replaced with `${PROVIDER_API_KEY}` env refs)
- Bot tokens (replaced with `${TELEGRAM_BOT_TOKEN}`)
- Google service account JSON contents
- Service/webhook URLs tied to a specific tenant

### Business identifiers
- Company names (the source fleet belongs to a specific operator)
- Brand names, product names, client names
- Client lists and named case studies
- Specific revenue numbers, growth figures, or performance claims
- Proprietary offer copy, pricing, sales methodology
- Internal Slack channel names and workspace URLs
- Google Sheet IDs, Monday.com board IDs, GHL list IDs
- Specific CRM contact IDs

### Playbook content
- Offer scripts, sales methodology details, voice/tone guides
- Named case studies ("Client X went from $10k to $40k")
- Proprietary frameworks referenced by name
- Editorial calendars tied to specific campaigns
- Any content that constitutes the source operator's trade secrets

## What remained

- **Structural patterns**: daily/weekly/monthly cadences, scorecard formats,
  escalation rules, session-startup rituals.
- **Role archetypes**: what a COO does vs. what a Finance Officer does —
  generic across any org.
- **Skill recommendations**: pointers to skill names (google-doc-report,
  slack-poller, etc.) without bundling the skill code itself. Skills have
  their own provenance and licenses; install them from their canonical source.
- **Config schema**: the shape of `openclaw.json` with env var placeholders,
  so rendering into a real config is a one-command step.

## If you're adapting this for your own org

You'll want to re-introduce things like:
- Your operator name(s) and Telegram IDs in `allowFrom`
- Your actual port assignments
- Your brand voice, client list, and playbook content **in files that are
  `.gitignore`d from any public mirror of your repo**

Don't commit operator-specific content to a fork that will be public. Keep
playbooks in a private sibling repo or in files excluded by `.gitignore`.
