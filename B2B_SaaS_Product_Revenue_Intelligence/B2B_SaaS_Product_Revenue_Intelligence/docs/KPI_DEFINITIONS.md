# KPI definitions and guardrails

- New accounts: distinct account_id by created_date.
- Activation rate: accounts with first_project_created divided by eligible accounts. Define an eligibility window in a production analysis.
- Paid revenue: sum paid_amount_usd. This is a cash-collected proxy, not recognized revenue.
- Invoiced amount: sum invoice_amount_usd, including failed invoices.
- MRR: active subscription monthly recurring amount at a point in time. Build a month-end active subscription snapshot.
- ARR run rate: month-end MRR × 12. Not booked annual revenue.
- Ended subscription share: ended subscriptions / all subscriptions in the extract. Not a monthly churn rate.
- GRR/NRR: require period-start recurring revenue plus churn, contraction and expansion movements.
- Cost per lead: marketing spend / leads. Not CAC; no lead-to-account mapping exists.
- ROAS: not calculable; no campaign-level attributed revenue.
- Experiment conversion: descriptive conversion per assigned variant. Statistical significance and causal inference are not established.
