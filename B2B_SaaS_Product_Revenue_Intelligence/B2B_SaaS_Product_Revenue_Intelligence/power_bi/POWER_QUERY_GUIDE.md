# Power Query setup

Import each CSV separately with Get Data > Text/CSV. Rename queries exactly: Accounts, Subscriptions, Invoices, Users, ProductEvents, MarketingSpend, ExperimentAssignments. Promote headers; trim text; set date columns to Date, money to Fixed Decimal Number, IDs to Text, leads to Whole Number, and converted_30d to True/False. Check row counts against source CSVs. Keep event, invoice and subscription facts separate.
