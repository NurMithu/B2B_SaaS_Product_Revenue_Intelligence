-- Recommended: SSMS > database > Tasks > Import Flat File, one CSV per table.
-- Or use BULK INSERT after replacing the path with a location accessible to SQL Server.
-- Example:
-- BULK INSERT dbo.Accounts FROM 'C:\\YOUR_PATH\\data\\accounts.csv'
-- WITH (FIRSTROW=2, FIELDTERMINATOR=',', ROWTERMINATOR='0x0a', TABLOCK);
-- Repeat for all seven CSVs. Validate counts after import.
SELECT 'Accounts' table_name, COUNT_BIG(*) row_count FROM dbo.Accounts
UNION ALL SELECT 'Subscriptions',COUNT_BIG(*) FROM dbo.Subscriptions
UNION ALL SELECT 'Invoices',COUNT_BIG(*) FROM dbo.Invoices
UNION ALL SELECT 'Users',COUNT_BIG(*) FROM dbo.Users
UNION ALL SELECT 'ProductEvents',COUNT_BIG(*) FROM dbo.ProductEvents
UNION ALL SELECT 'MarketingSpend',COUNT_BIG(*) FROM dbo.MarketingSpend
UNION ALL SELECT 'ExperimentAssignments',COUNT_BIG(*) FROM dbo.ExperimentAssignments;
