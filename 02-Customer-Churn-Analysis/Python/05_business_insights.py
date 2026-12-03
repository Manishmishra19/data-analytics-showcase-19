
import pandas as pd

# Load the cleaned dataset
df = pd.read_csv('data/processed/telco_churn_cleaned.csv')

print("Dataset preview:")
print(df.head())

# Overall customer churn
total_customers = df['customerid'].nunique()
churned_customers = df[df['churn'] == 'Yes']['customerid'].nunique()
retained_customers = df[df['churn'] == 'No']['customerid'].nunique()

churn_rate = (churned_customers / total_customers) * 100
retention_rate = (retained_customers / total_customers) * 100

print("\n1. Overall Customer Churn")
print("Total customers:", total_customers)
print("Churned customers:", churned_customers)
print("Retained customers:", retained_customers)
print("Churn rate:", round(churn_rate, 2), "%")
print("Retention rate:", round(retention_rate, 2), "%")

# Contract-wise analysis
contract_analysis = df.groupby('contract').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

contract_analysis['churn_rate'] *= 100

highest_contract = contract_analysis['churn_rate'].idxmax()

print("\n2. Contract-wise Insight")
print(contract_analysis.round(2))
print("Highest churn rate:", highest_contract)

# Tenure-wise analysis
tenure_analysis = df.groupby('tenure_group', observed=True).agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

tenure_analysis['churn_rate'] *= 100

highest_tenure = tenure_analysis['churn_rate'].idxmax()

print("\n3. Tenure-wise Insight")
print(tenure_analysis.round(2))
print("Highest churn rate:", highest_tenure)

# Payment method analysis
payment_analysis = df.groupby('paymentmethod').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

payment_analysis['churn_rate'] *= 100

highest_payment = payment_analysis['churn_rate'].idxmax()

print("\n4. Payment Method-wise Insight")
print(payment_analysis.round(2))
print("Highest churn rate:", highest_payment)

# Internet service analysis
internet_analysis = df.groupby('internetservice').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

internet_analysis['churn_rate'] *= 100

highest_internet = internet_analysis['churn_rate'].idxmax()

print("\n5. Internet Service-wise Insight")
print(internet_analysis.round(2))
print("Highest churn rate:", highest_internet)

# Tech support analysis
support_analysis = df.groupby('techsupport').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

support_analysis['churn_rate'] *= 100

highest_support = support_analysis['churn_rate'].idxmax()

print("\n6. Tech Support-wise Insight")
print(support_analysis.round(2))
print("Highest churn rate:", highest_support)

# Compare charges for churned and retained customers
charges_analysis = df.groupby('churn').agg(
    total_customers=('customerid', 'count'),
    average_monthly_charges=('monthlycharges', 'mean'),
    average_total_charges=('totalcharges', 'mean')
)

print("\n7. Charges Comparison")
print(charges_analysis.round(2))

print("\nBusiness insights analysis completed.")
