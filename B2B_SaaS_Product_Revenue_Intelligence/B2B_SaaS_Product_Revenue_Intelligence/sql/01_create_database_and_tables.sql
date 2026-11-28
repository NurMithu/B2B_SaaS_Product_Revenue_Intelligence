IF DB_ID('SaaS_Product_Analytics') IS NULL CREATE DATABASE SaaS_Product_Analytics;
GO
USE SaaS_Product_Analytics;
GO
DROP TABLE IF EXISTS dbo.ExperimentAssignments, dbo.MarketingSpend, dbo.ProductEvents, dbo.Users,
 dbo.Invoices, dbo.Subscriptions, dbo.Accounts;
GO
CREATE TABLE dbo.Accounts(
 account_id varchar(10) PRIMARY KEY, created_date date NOT NULL, segment varchar(30),
 country varchar(60), acquisition_channel varchar(40), initial_plan varchar(30),
 industry varchar(50), employee_band varchar(20), initial_mrr_usd decimal(12,2));
CREATE TABLE dbo.Subscriptions(
 subscription_id varchar(12) PRIMARY KEY, account_id varchar(10) NOT NULL,
 start_date date NOT NULL, end_date date NULL, plan varchar(30),
 mrr_usd decimal(12,2), currency char(3), billing_period varchar(20),
 CONSTRAINT FK_Subscriptions_Accounts FOREIGN KEY(account_id) REFERENCES dbo.Accounts(account_id));
CREATE TABLE dbo.Invoices(
 invoice_id varchar(12) PRIMARY KEY, subscription_id varchar(12), account_id varchar(10),
 invoice_date date NOT NULL, invoice_amount_usd decimal(12,2), paid_amount_usd decimal(12,2),
 invoice_status varchar(20), currency char(3));
CREATE TABLE dbo.Users(user_id varchar(12) PRIMARY KEY, account_id varchar(10), signup_date date, user_role varchar(20));
CREATE TABLE dbo.ProductEvents(event_id varchar(14) PRIMARY KEY, user_id varchar(12), account_id varchar(10),
 event_date date, event_name varchar(50), platform varchar(20));
CREATE TABLE dbo.MarketingSpend(month_start date, channel varchar(40), spend_usd decimal(12,2), leads int,
 CONSTRAINT PK_MarketingSpend PRIMARY KEY(month_start,channel));
CREATE TABLE dbo.ExperimentAssignments(assignment_id varchar(12) PRIMARY KEY, account_id varchar(10),
 experiment_name varchar(80), variant varchar(20), assigned_date date, converted_30d bit);
