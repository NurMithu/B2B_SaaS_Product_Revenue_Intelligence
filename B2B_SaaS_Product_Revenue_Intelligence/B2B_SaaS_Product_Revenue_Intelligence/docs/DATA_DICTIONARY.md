# Data dictionary

| CSV | Grain | Key | Description |
|---|---|---|---|
| accounts.csv | one account | account_id | Acquisition, segment, geography, industry |
| subscriptions.csv | one subscription | subscription_id | Start/end dates, plan and MRR |
| invoices.csv | one invoice | invoice_id | Invoice and paid amounts by date |
| users.csv | one user | user_id | Account membership and role |
| product_events.csv | one event | event_id | Product milestone activity |
| marketing_spend.csv | month + channel | month_start, channel | Spend and lead totals |
| experiment_assignments.csv | one account assignment | assignment_id | Simulated experiment variant and outcome |

All data is synthetic, USD, and covers 2024-01-01 through 2025-12-31.
