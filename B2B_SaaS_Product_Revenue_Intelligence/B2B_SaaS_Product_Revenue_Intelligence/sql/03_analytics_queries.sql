USE SaaS_Product_Analytics;
-- QA
SELECT account_id,COUNT(*) n FROM dbo.Accounts GROUP BY account_id HAVING COUNT(*)>1;
SELECT * FROM dbo.Invoices WHERE invoice_amount_usd<0 OR paid_amount_usd<0 OR paid_amount_usd>invoice_amount_usd;
SELECT * FROM dbo.Subscriptions WHERE end_date<start_date OR mrr_usd<0;

-- Monthly invoiced and collected amounts
SELECT DATEFROMPARTS(YEAR(invoice_date),MONTH(invoice_date),1) month_start,
 SUM(invoice_amount_usd) invoiced_usd,SUM(paid_amount_usd) paid_usd,
 COUNT(*) invoice_count,SUM(CASE WHEN invoice_status='Failed' THEN 1 ELSE 0 END) failed_count
FROM dbo.Invoices GROUP BY DATEFROMPARTS(YEAR(invoice_date),MONTH(invoice_date),1) ORDER BY month_start;

-- Acquisition channel activation (account grain)
WITH a AS (
 SELECT ac.account_id,ac.acquisition_channel,
 MAX(CASE WHEN pe.event_name='first_project_created' THEN 1 ELSE 0 END) activated
 FROM dbo.Accounts ac LEFT JOIN dbo.ProductEvents pe ON ac.account_id=pe.account_id
 GROUP BY ac.account_id,ac.acquisition_channel)
SELECT acquisition_channel,COUNT(*) accounts,SUM(activated) activated_accounts,
 CAST(1.0*SUM(activated)/NULLIF(COUNT(*),0) AS decimal(8,4)) activation_rate
FROM a GROUP BY acquisition_channel ORDER BY accounts DESC;

-- Onboarding funnel: distinct accounts at each milestone
SELECT event_name,COUNT(DISTINCT account_id) accounts_reaching
FROM dbo.ProductEvents GROUP BY event_name;

-- Subscription end share by segment (not monthly churn rate)
SELECT ac.segment,COUNT(*) subscriptions,
 SUM(CASE WHEN s.end_date IS NOT NULL THEN 1 ELSE 0 END) ended,
 CAST(1.0*SUM(CASE WHEN s.end_date IS NOT NULL THEN 1 ELSE 0 END)/COUNT(*) AS decimal(8,4)) ended_share
FROM dbo.Subscriptions s JOIN dbo.Accounts ac ON ac.account_id=s.account_id GROUP BY ac.segment;

-- Channel cost per lead proxy. Not CAC: there is no lead-to-account attribution.
SELECT channel,SUM(spend_usd) spend_usd,SUM(leads) leads,
 SUM(spend_usd)/NULLIF(SUM(leads),0) cost_per_lead_proxy
FROM dbo.MarketingSpend GROUP BY channel;

-- Simulated experiment descriptive rates only
SELECT experiment_name,variant,COUNT(*) assigned,
 SUM(CAST(converted_30d AS int)) conversions,
 AVG(1.0*CAST(converted_30d AS int)) conversion_rate
FROM dbo.ExperimentAssignments GROUP BY experiment_name,variant;
