# Customer Churn Analysis – Dataset

## About This Dataset
Is dataset mein customer ke account, services, aur billing se judi details hain, jisse yeh samajhne mein madad milti hai ki customers churn kyun karte hain aur unhe kaise retain kiya ja sakta hai.

## Quick Summary
- Total Records: 7,043
- Total Columns: 23 (including columns created during data cleaning)
- Missing Values: 0
- Duplicate Records: 0
- Target Column: `churn` (analysis aur calculations ke liye `churn_flag` bhi use hua hai)

## Main Columns
- Customer Basics: `customerid`, `gender`, `seniorcitizen`
- Profile & Tenure: `partner`, `dependents`, `tenure`, `tenure_group`
- Services Used: `phoneservice`, `multiplelines`, `internetservice`, `onlinesecurity`, `onlinebackup`, `deviceprotection`, `techsupport`, `streamingtv`, `streamingmovies`
- Billing & Plans: `contract`, `paperlessbilling`, `paymentmethod`, `monthlycharges`, `totalcharges`
- Churn Status: `churn`, `churn_flag`

## Files
- `telco_churn_cleaned.csv` — Cleaned file jo analysis, SQL, aur charts ke liye ready hai.
- `WA_Fn-UseC_-Telco-Customer-Churn.csv` — Original raw file (agar is folder mein rakhi hai).

## How It Was Prepared
`telco_churn_cleaned.csv` ko `WA_Fn-UseC_-Telco-Customer-Churn.csv` se data cleaning script (`02_data_cleaning.py`) ke zariye clean karke banaya gaya hai.
