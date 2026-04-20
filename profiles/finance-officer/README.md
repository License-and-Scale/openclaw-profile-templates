# Finance Officer Archetype

An agent that watches the money: daily transaction review, budget variance,
billing reconciliation, P&L, AR aging.

## When to use this

You want an agent that:

- Catches duplicate charges, unused subscriptions, and anomalies before you do
- Reconciles billing against scheduled invoices every day
- Produces daily / weekly / monthly / quarterly finance reports on a fixed cadence
- Never touches write endpoints on any bank or billing system

This archetype is **read-only by design**. It flags, reports, and recommends.
It never moves money, changes subscriptions, or contacts customers.

## What you'll customize

1. `IDENTITY.md` — pick a handle, set thresholds, add bank/billing account list
2. A `ROLE.md` at the workspace root with:
   - Red-flag thresholds (dollar amount, % deviation)
   - List of connected accounts (grouped by entity if multiple)
   - Source-of-truth dashboard for P&L reconciliation
3. `config/credentials.md` — read-only API credentials
4. Scope boundaries between business entities (if you run more than one)

## Security notes

- Set bank/billing/payroll APIs to **read-only scopes** before connecting
- Never post full account numbers or balances in public channels
- Use Telegram DM (or equivalent private channel) for RED flags
- If the agent ever proposes a transfer, payment, or account change — block it
