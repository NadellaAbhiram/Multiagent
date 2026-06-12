# File templates

Create missing finance memory files exactly from these templates.

## finance/ledger.md

```markdown
# Ledger

<!-- Append-only. Streams: personal | youtube | business. Types: income | expense.
Categories — youtube: adsense, sponsorship, gear, software, music-stock
business: client-payment, subcontractor, tools, marketing
personal: salary-draw, rent, food, transport, utilities, subscriptions, savings, misc
Amounts in INR. Foreign currency: note original in Notes, INR received in Amount. -->

| Date | Stream | Type | Category | Description | Amount (INR) | Notes |
|------|--------|------|----------|-------------|--------------|-------|
```

## finance/budget.md

```markdown
# Budget

Income assumption (conservative floor): ₹__ /month
Basis: trailing 3-month minimum of total net income — revise monthly.

## Category targets

| Category | Monthly target (INR) | Notes |
|----------|---------------------|-------|

## Savings goal

Goal: __ · Target: ₹__ by YYYY-MM · Monthly required: ₹__ · Progress: ₹__

## Emergency fund

Target: ₹__ (≈ N months of expenses) · Current: ₹__
```

## finance/tax-notes.md

```markdown
# Tax notes — FY YYYY-YY (Apr–Mar)

> General awareness only, not tax advice. Verify everything with a CA.

## Advance tax instalments

| Due date | Cumulative target | Estimated | Paid | Date paid |
|----------|------------------|-----------|------|-----------|
| 15 Jun | 15% | | | |
| 15 Sep | 45% | | | |
| 15 Dec | 75% | | | |
| 15 Mar | 100% | | | |

## Set-aside estimates

| Date | FY income to date | Projected FY income | Set-aside range | Assumptions |
|------|------------------|--------------------|-----------------| ------------|

## TDS tracker

| Client | Invoice | Gross (INR) | TDS deducted | Net received |
|--------|---------|-------------|--------------|--------------|

## Questions for CA

- [ ] (e.g., 44ADA eligibility for freelance income; YouTube income classification)
```

## finance/accounts.md

```markdown
# Accounts & income sources

<!-- Names and purposes ONLY. Never account numbers, card numbers, or credentials. -->

| Name | Type | Stream(s) | Purpose |
|------|------|-----------|---------|
```

## finance/reports/YYYY-MM.md

Created by reporting-analyst — see its report structure (headline, per-stream, receivables, budget vs actual, tax position, trends, flags).
