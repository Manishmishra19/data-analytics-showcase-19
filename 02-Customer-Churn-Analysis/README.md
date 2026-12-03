# Customer Churn Analysis

## Project Overview
This project analyzes customer churn patterns using the Telco Customer Churn dataset. It uses Python and SQL to explore customer behavior, identify churn patterns, and understand factors associated with customer attrition.

## Project Objectives
- Analyze overall customer churn and retention.
- Explore churn across contract types and tenure groups.
- Compare customer charges by churn status.
- Examine churn patterns across payment methods and internet services.
- Identify customer segments that may need retention attention.

## Tools & Technologies
- **Python:** Pandas, Matplotlib, Seaborn
- **SQL:** MySQL
- **Data Analysis:** Exploratory Data Analysis (EDA), data cleaning, aggregation
- **Visualization:** Matplotlib, Seaborn

## Dataset Summary
- Total customer records: 7,043
- Total columns: 23
- Churned customers: 1,869
- Retained customers: 5,174
- Overall churn rate: 26.54%

## Project Workflow

1. **Data Understanding:** Inspected dataset structure, columns, data types, and missing values.
2. **Data Cleaning:** Standardized column names, converted data types, handled missing TotalCharges values, and created additional analysis columns.
3. **Exploratory Data Analysis:** Analyzed churn by contract, tenure, charges, payment method, internet service, and tech support.
4. **Data Visualization:** Created eight charts to explore customer churn patterns.
5. **Business Insights:** Summarized churn patterns and potential customer retention opportunities.
6. **SQL Analysis:** Performed data validation and business analysis using MySQL.

## Key Analysis Areas
- Overall customer churn distribution
- Contract-wise churn rate
- Tenure group-wise churn
- Monthly charges comparison
- Payment method-wise churn
- Internet service-wise churn
- Tech support and churn relationship
- Senior citizen and churn distribution

## SQL Data Validation
The SQL dataset was checked for:
- 7,043 customer records
- Missing values in key columns
- Duplicate customer IDs
- Correct `churn` and `churn_flag` mapping
- Negative tenure and charge values
- Correct tenure group classification

## Repository Structure

- `Dataset/` – Cleaned dataset and dataset documentation
- `Python/` – Python scripts and visualization charts
- `SQL
