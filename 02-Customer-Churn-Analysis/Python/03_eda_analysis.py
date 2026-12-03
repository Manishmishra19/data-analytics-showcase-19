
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

# Churn by contract type
contract_analysis = df.groupby('contract').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

contract_analysis['churn_rate'] *= 100

print("\n2. Contract-wise Churn")
print(contract_analysis.round(2))

# Churn by customer tenure
tenure_analysis = df.groupby('tenure_group', observed=True).agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

tenure_analysis['churn_rate'] *= 100

print("\n3. Tenure-wise Churn")
print(tenure_analysis.round(2))

# Compare charges for churned and retained customers
charges_analysis = df.groupby('churn').agg(
    total_customers=('customerid', 'count'),
    average_monthly_charges=('monthlycharges', 'mean'),
    average_total_charges=('totalcharges', 'mean')
)

print("\n4. Charges Comparison")
print(charges_analysis.round(2))

# Churn by payment method
payment_analysis = df.groupby('paymentmethod').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

payment_analysis['churn_rate'] *= 100

print("\n5. Payment Method-wise Churn")
print(payment_analysis.round(2))

# Churn by internet service
internet_analysis = df.groupby('internetservice').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

internet_analysis['churn_rate'] *= 100

print("\n6. Internet Service-wise Churn")
print(internet_analysis.round(2))

# Churn by tech support
support_analysis = df.groupby('techsupport').agg(
    total_customers=('customerid', 'count'),
    churned_customers=('churn_flag', 'sum'),
    churn_rate=('churn_flag', 'mean')
)

support_analysis['churn_rate'] *= 100

print("\n7. Tech Support-wise Churn")
print(support_analysis.round(2))

print("\nEDA completed successfully.")
