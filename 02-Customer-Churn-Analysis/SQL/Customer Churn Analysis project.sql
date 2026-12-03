-- Customer Churn Analysis
-- Database: customer_churn_db

CREATE DATABASE IF NOT EXISTS customer_churn_db;
USE customer_churn_db;


-- Create customer table

CREATE TABLE IF NOT EXISTS telco_customers (
    customerid VARCHAR(30) PRIMARY KEY,
    gender VARCHAR(15),
    seniorcitizen INT,
    partner VARCHAR(5),
    dependents VARCHAR(5),
    tenure INT,
    phoneservice VARCHAR(30),
    multiplelines VARCHAR(30),
    internetservice VARCHAR(30),
    onlinesecurity VARCHAR(30),
    onlinebackup VARCHAR(30),
    deviceprotection VARCHAR(30),
    techsupport VARCHAR(30),
    streamingtv VARCHAR(30),
    streamingmovies VARCHAR(30),
    contract VARCHAR(30),
    paperlessbilling VARCHAR(10),
    paymentmethod VARCHAR(50),
    monthlycharges DECIMAL(10,2),
    totalcharges DECIMAL(12,2),
    churn VARCHAR(5),
    churn_flag INT,
    tenure_group VARCHAR(30)
);


-- Check table and imported data

SHOW TABLES;

SELECT *
FROM telco_customers
LIMIT 10;


-- Data quality checks

-- 1. Check total records
SELECT COUNT(*) AS total_records
FROM telco_customers;

-- 2. Check missing values
SELECT
    SUM(customerid IS NULL) AS missing_customerid,
    SUM(gender IS NULL) AS missing_gender,
    SUM(tenure IS NULL) AS missing_tenure,
    SUM(contract IS NULL) AS missing_contract,
    SUM(monthlycharges IS NULL) AS missing_monthlycharges,
    SUM(totalcharges IS NULL) AS missing_totalcharges,
    SUM(churn IS NULL) AS missing_churn,
    SUM(churn_flag IS NULL) AS missing_churn_flag,
    SUM(tenure_group IS NULL) AS missing_tenure_group
FROM telco_customers;

-- 3. Check blank customer IDs
SELECT COUNT(*) AS blank_customer_ids
FROM telco_customers
WHERE TRIM(customerid) = '';

-- 4. Check duplicate customer IDs
SELECT
    customerid,
    COUNT(*) AS duplicate_count
FROM telco_customers
GROUP BY customerid
HAVING COUNT(*) > 1;

-- 5. Check available churn values
SELECT
    churn,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY churn;

-- 6. Verify churn and churn_flag values
SELECT COUNT(*) AS mismatched_records
FROM telco_customers
WHERE (churn = 'Yes' AND (churn_flag IS NULL OR churn_flag <> 1))
   OR (churn = 'No' AND (churn_flag IS NULL OR churn_flag <> 0))
   OR churn NOT IN ('Yes', 'No');

-- 7. Check invalid numeric values
SELECT *
FROM telco_customers
WHERE tenure < 0
   OR monthlycharges < 0
   OR totalcharges < 0;

-- 8. Review customer tenure groups
SELECT
    tenure_group,
    MIN(tenure) AS min_tenure,
    MAX(tenure) AS max_tenure,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY tenure_group
ORDER BY min_tenure;


-- Customer churn analysis

-- 1. Total customers
SELECT
    COUNT(DISTINCT customerid) AS total_customers
FROM telco_customers;

-- 2. Total churned customers
SELECT
    COUNT(*) AS churned_customers
FROM telco_customers
WHERE churn = 'Yes';

-- 3. Overall churn rate
SELECT
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM telco_customers;

-- 4. Contract-wise churn rate
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM telco_customers
GROUP BY contract
ORDER BY churn_rate DESC;

-- 5. Tenure group-wise churn
SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM telco_customers
GROUP BY tenure_group
ORDER BY churn_rate DESC;

-- 6. Payment method-wise churn
SELECT
    paymentmethod,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM telco_customers
GROUP BY paymentmethod
ORDER BY churn_rate DESC;

-- 7. Average monthly charges by churn status
SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(monthlycharges), 2) AS avg_monthly_charges
FROM telco_customers
GROUP BY churn
ORDER BY churn;

-- 8. Identify potential retention candidates
SELECT
    customerid,
    contract,
    tenure,
    monthlycharges,
    paymentmethod
FROM telco_customers
WHERE churn = 'No'
  AND contract = 'Month-to-month'
  AND tenure <= 12
ORDER BY monthlycharges DESC;

-- 9. Estimate monthly revenue associated with churned customers
SELECT
    COUNT(*) AS churned_customers,
    ROUND(SUM(monthlycharges), 2) AS monthly_revenue_at_risk
FROM telco_customers
WHERE churn = 'Yes';

-- 10. Tech support-wise churn
SELECT
    techsupport,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM telco_customers
GROUP BY techsupport
ORDER BY churn_rate DESC;

-- 11. Internet service-wise churn
SELECT
    internetservice,
    COUNT(*) AS total_customers,
    SUM(churn_flag) AS churned_customers,
    ROUND(AVG(churn_flag) * 100, 2) AS churn_rate
FROM telco_customers
GROUP BY internetservice
ORDER BY churn_rate DESC;


-- Retention recommendations

-- Review onboarding and support for customers in their early tenure.

-- Explore suitable long-term plans and loyalty benefits for
-- customers currently on month-to-month contracts.

-- Review technical support availability and recurring customer complaints.

-- Examine higher monthly charges and identify suitable plan options.
