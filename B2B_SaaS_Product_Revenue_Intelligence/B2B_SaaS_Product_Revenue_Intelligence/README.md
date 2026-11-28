# B2B SaaS Product & Revenue Intelligence

End-to-end portfolio project demonstrating SQL Server, Python, data modelling, DAX and executive reporting for remote Data Analyst, BI Analyst and Product Analyst roles.

> **Data disclosure:** All records are synthetic and generated specifically for this portfolio project. They do not represent a real company, customers, revenue, experiment or commercial outcome.

## Business questions
1. How are new accounts and recurring revenue trending?
2. Which acquisition channels bring accounts with stronger activation?
3. Where do accounts drop out of the onboarding funnel?
4. How do paid invoices, MRR, ARR run rate and billing failures change over time?
5. Which segments show stronger retention and product engagement?
6. What does the simulated onboarding experiment show descriptively?

## Stack
SQL Server / T-SQL, Python, pandas, NumPy, Power BI Desktop and DAX.

## Structure
- `data/`: synthetic CSV source tables
- `sql/`: SQL Server schema, load instructions and analytical queries
- `power_bi/`: semantic model, Power Query setup and DAX measures
- `docs/`: KPI definitions, data dictionary, dashboard blueprint and interview guide

## Run
1. Install Python dependencies: `pip install pandas numpy`.
2. Import the CSVs in `data/` into SQL Server using SSMS Import Flat File Wizard.
3. Execute `sql/01_create_database_and_tables.sql`, then load the tables and run `sql/03_analytics_queries.sql`.
4. Import the CSVs into Power BI Desktop, follow `power_bi/DATA_MODEL.md`, then add `power_bi/MEASURES.dax`.
5. Build the report using `docs/DASHBOARD_BLUEPRINT.md`.

## Analytical safeguards
- Invoice, subscription and event grains remain separate to prevent revenue inflation.
- Paid invoice amount is a cash-collected proxy, not GAAP revenue.
- ARR is month-end MRR × 12, an annualized run-rate proxy, not booked annual revenue.
- Marketing data has no lead-to-customer attribution, so CAC and ROAS are not claimed.
- The experiment is simulated and descriptive, not evidence of causal impact.
- Churn, GRR and NRR require carefully defined period snapshots and movements; see KPI definitions.

Present this as a simulated business analytics case study. Do not describe generated results as real client impact.
