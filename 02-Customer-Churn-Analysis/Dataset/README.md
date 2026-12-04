# Customer Churn Analysis – Dataset

## About This Dataset
This dataset contains customer account, service usage, and billing information. It helps analyze customer churn patterns and identify factors that may influence customer retention.

## Quick Summary
- **Total Records:** 7,043
- **Total Columns:** 23 (including columns created during data cleaning)
- **Missing Values:** 0
- **Duplicate Records:** 0
- **Target Column:** `churn` (`churn_flag` is also used for analysis and calculations)

## Main Columns
- **Customer Basics:** `customerid`, `gender`, `seniorcitizen`
- **Profile & Tenure:** `partner`, `dependents`, `tenure`, `tenure_group`
- **Services Used:** `phoneservice`, `multiplelines`, `internetservice`, `onlinesecurity`, `onlinebackup`, `deviceprotection`, `techsupport`, `streamingtv`, `streamingmovies`
- **Billing & Plans:** `contract`, `paperlessbilling`, `paymentmethod`, `monthlycharges`, `totalcharges`
- **Churn Status:** `churn`, `churn_flag`

## Files
- `telco_churn_cleaned.csv` – The cleaned dataset, ready for analysis, SQL queries, and visualizations.
- `WA_Fn-UseC_-Telco-Customer-Churn.csv` – The original raw dataset (if included in this folder).

## How It Was Prepared
The `telco_churn_cleaned.csv` file was created by cleaning the original `WA_Fn-UseC_-Telco-Customer-Churn.csv` dataset using the `02_data_cleaning.py` script.
