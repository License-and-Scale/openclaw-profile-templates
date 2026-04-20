# OpenClaw Profile Templates

Free, reusable profile templates for [OpenClaw](https://github.com/ruvnet/openclaw) agents.

Each archetype is a blank-canvas role definition (COO, Marketing Manager, Finance
Officer, Recruiter, etc.) that any operator can drop in, customize, and deploy.

No credentials. No names. No proprietary playbooks. Just structure.

---

## What's in here

```
profiles/                    # Role archetypes — one directory per role
  coo/
    README.md                # What this agent does
    IDENTITY.md              # Fill-in-the-blank identity spec
    openclaw.json.template   # Config skeleton (env var placeholders only)
    skills.txt               # Recommended skills for this role

  marketing-manager/
  finance-officer/
  sales-intelligence/
  email-marketing-manager/
  performance-coach/
  recruiter/
  operations-manager/
  knowledge-bot/
  content-researcher/
  client-success-manager/
  disputes-specialist/
  webinar-operator/
  fractional-cmo/
  website-replicator/
  customer-support-rep/

scripts/
  bootstrap.sh               # Interactive profile setup helper
  render-config.sh           # Substitute env vars into openclaw.json.template

docs/
  SCRUB-REPORT.md            # What was stripped from source material, and why
```

---

## Quick start

Pick a role archetype, copy it into a new OpenClaw profile, fill in the blanks:

```bash
# 1. Pick an archetype
ARCHETYPE=coo

# 2. Create a new OpenClaw profile for it
openclaw configure --profile my-coo

# 3. Copy the archetype's IDENTITY.md into the workspace
cp profiles/$ARCHETYPE/IDENTITY.md ~/.openclaw-my-coo/workspace/IDENTITY.md

# 4. Render the config template (replaces ${ENV_VAR} with real values)
./scripts/render-config.sh profiles/$ARCHETYPE/openclaw.json.template \
    > ~/.openclaw-my-coo/openclaw.json

# 5. Install the recommended skills for this role
while read -r skill; do
  openclaw skills install "$skill" --profile my-coo
done < profiles/$ARCHETYPE/skills.txt
```

Or use the interactive bootstrap:

```bash
./scripts/bootstrap.sh
```

---

## Required environment variables

Every template uses env var placeholders instead of hardcoded values. Set these
in your profile's `.env` before rendering the config:

| Variable                      | What it's for                                   |
|-------------------------------|-------------------------------------------------|
| `ANTHROPIC_API_KEY`           | Anthropic auth (primary provider)               |
| `OPENCLAW_GATEWAY_TOKEN`      | Gateway auth (generate with `openssl rand -hex 24`) |
| `TELEGRAM_BOT_TOKEN`          | Telegram bot for this agent (from @BotFather)   |
| `OPENCLAW_GATEWAY_PORT`       | Local port (e.g. 18790 — pick anything free)    |
| `OWNER_TG_USER_ID`            | Your Telegram user ID (for allowFrom)           |

Skill-specific env vars (only needed if you install that skill):

| Variable                    | Skill                 |
|-----------------------------|-----------------------|
| `GOOGLE_SERVICE_ACCOUNT_JSON` | google-calendar, google-sheets, google-doc-report |
| `HYROS_API_KEY`             | hyros-api             |
| `SLACK_BOT_TOKEN`           | slack-poller, slack-respond |
| `GRAIN_API_KEY`             | grain-ingest          |

---

## Archetypes

| Archetype                | Role                                                 | Reports To |
|--------------------------|------------------------------------------------------|------------|
| `coo`                    | Chief Operating Officer — delegates to all other agents | Owner      |
| `marketing-manager`      | Creates marketing content, analyzes ads, builds funnels | COO        |
| `finance-officer`        | Cash flow, expense audits, P&L reconciliation        | Owner      |
| `sales-intelligence`     | Analyzes sales calls, tracks closer performance      | COO        |
| `email-marketing-manager`| Writes and sends daily emails to a list              | Marketing  |
| `performance-coach`      | Personal health, nutrition, habit accountability     | Owner (personal) |
| `recruiter`              | Talent sourcing, screening, pipeline management      | COO        |
| `operations-manager`     | SOPs, process audits, tooling + vendor management    | COO        |
| `knowledge-bot`          | RAG over a corpus of docs — answers with citations   | Owner      |
| `content-researcher`     | Competitor watch, content mining, trend spotting     | Marketing  |
| `client-success-manager` | Engagement, churn alerts, QBRs, expansion signals    | COO        |
| `disputes-specialist`    | Chargebacks, evidence packs, dispute-rate monitoring | Finance    |
| `webinar-operator`       | Webinar lifecycle: registration → replay → attribution | Marketing |
| `fractional-cmo`         | Marketing STRATEGY advisor (not execution)           | Owner      |
| `website-replicator`     | Forensic competitor-site pattern extraction          | Marketing  |
| `customer-support-rep`   | Tier-1 ticket triage, FAQ answers, escalation routing | Client Success |

---

## Philosophy

These templates are intentionally **thin**:

- They describe **what the role does**, not **how any specific company does it**.
- They include **structural patterns** (morning check-ins, scorecards, escalation rules)
  but not **brand-specific content** (client lists, playbooks, offer copy).
- They point at **skills you can install** rather than bundling third-party skill code.

If you want to fork-and-customize, every file is designed to be edited — nothing
is a one-size-fits-all black box.

---

## License

MIT. Use freely. Attribution appreciated but not required.

See [docs/SCRUB-REPORT.md](docs/SCRUB-REPORT.md) for a note on what was stripped
from the source material this template was distilled from.
