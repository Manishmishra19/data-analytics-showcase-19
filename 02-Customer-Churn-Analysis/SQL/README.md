# Customer Churn Analysis – SQL

## Overview
This folder contains SQL queries used to analyze customer churn patterns in the Telco Customer Churn dataset.

## Database
- Database: `customer_churn_db`
- Table: `telco_customers`
- Total Records: 7,043
- Total Columns: 23

## Data Validation
The following data quality checks were performed:
- Verified total customer records.
- Checked missing values in key columns.
- Checked duplicate customer IDs.
- Validated `churn` and `churn_flag` mapping.
- Checked negative tenure and charges.
- Verified customer tenure groups.

## SQL Analysis
The SQL queries cover:
- Overall customer churn
- Contract-wise churn rate
- Tenure group-wise churn
- Payment method-wise churn
- Monthly charges comparison
- Potential retention candidates
- Monthly charges associated with churned customers
- Tech support and internet service analysis

## Key SQL Concepts
- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate functions: COUNT(), SUM(), AVG()
- CASE statements
- DISTINCT
- Data validation and conditional aggregation

## Files
- `customer_churn_analysis.sql` – SQL database setup, data validation, and business analysis queries.

## Note
This is a portfolio project using a sample Telco Customer Churn dataset. The analysis identifies patterns and potential retention opportunities; it does not represent actual company business outcomes.# Customer Churn Analysis – SQL

This folder contains SQL queries used for customer churn analysis.
