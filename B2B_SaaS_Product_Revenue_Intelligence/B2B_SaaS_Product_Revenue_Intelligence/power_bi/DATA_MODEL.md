# Semantic model and grain

Dimensions: `DimAccount` (one row/account), `DimDate` (continuous calendar), `DimChannel`, `DimPlan`.

Facts:
- `FactSubscription`: one row/subscription_id
- `FactInvoice`: one row/invoice_id
- `FactProductEvent`: one row/event_id
- `FactMarketingSpend`: one row/month_start + channel
- `FactExperiment`: one row/assignment_id

Use one-to-many, single-direction relationships from dimensions to facts. Connect DimAccount to each account-keyed fact. Use DimDate with invoice_date and event_date; use inactive/role-playing date relationships for other date roles. Do not directly join event rows to invoices or subscriptions at row level. Mark DimDate as the date table.

For month-end MRR, create a monthly subscription snapshot table where start_date <= snapshot_date and end_date is blank or later than snapshot_date. Sum active subscription MRR for each month-end. Do not sum subscription MRR across all dates.
