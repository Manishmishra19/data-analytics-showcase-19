

import os
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns
from matplotlib.ticker import PercentFormatter

# Load the cleaned dataset
df = pd.read_csv('data/processed/telco_churn_cleaned.csv')

print("Dataset loaded successfully.")
print(df.head())

# Save charts in this folder
os.makedirs('outputs/visualizations', exist_ok=True)

sns.set_theme(style='whitegrid')

# Customer churn distribution
churn_counts = df['churn'].value_counts()

plt.figure(figsize=(7, 7))
plt.pie(
    churn_counts,
    labels=['Retained' if label == 'No' else 'Churned'
            for label in churn_counts.index],
    autopct='%1.1f%%',
    startangle=90
)

plt.title('Customer Churn Distribution')
plt.tight_layout()
plt.savefig('outputs/visualizations/01_customer_churn_distribution.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

# Churn rate by contract type
plt.figure(figsize=(9, 5))

ax = sns.barplot(
    data=df,
    x='contract',
    y='churn_flag',
    estimator='mean'
)

ax.yaxis.set_major_formatter(PercentFormatter(1))

plt.title('Churn Rate by Contract Type')
plt.xlabel('Contract Type')
plt.ylabel('Churn Rate')
plt.tight_layout()
plt.savefig('outputs/visualizations/02_contract_wise_churn.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

# Customer tenure by churn status
plt.figure(figsize=(9, 5))

sns.histplot(
    data=df,
    x='tenure',
    hue='churn',
    bins=20,
    multiple='stack'
)

plt.title('Customer Tenure Distribution by Churn Status')
plt.xlabel('Tenure (Months)')
plt.ylabel('Number of Customers')
plt.tight_layout()
plt.savefig('outputs/visualizations/03_tenure_distribution.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

# Monthly charges comparison
plt.figure(figsize=(8, 5))

sns.boxplot(
    data=df,
    x='churn',
    y='monthlycharges'
)

plt.title('Monthly Charges by Customer Churn Status')
plt.xlabel('Customer Churn')
plt.ylabel('Monthly Charges')
plt.tight_layout()
plt.savefig('outputs/visualizations/04_monthly_charges_vs_churn.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

# Correlation between numerical columns
numeric_df = df.select_dtypes(include=['number'])

plt.figure(figsize=(12, 8))
sns.heatmap(
    numeric_df.corr(),
    annot=True,
    cmap='coolwarm',
    fmt='.2f'
)

plt.title('Customer Churn Correlation Heatmap')
plt.tight_layout()
plt.savefig('outputs/visualizations/05_correlation_heatmap.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

# Churn by payment method
plt.figure(figsize=(10, 5))

sns.countplot(
    data=df,
    x='paymentmethod',
    hue='churn'
)

plt.title('Customer Churn by Payment Method')
plt.xlabel('Payment Method')
plt.ylabel('Number of Customers')
plt.xticks(rotation=20)
plt.tight_layout()
plt.savefig('outputs/visualizations/06_payment_method_vs_churn.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

# Churn by tech support status
plt.figure(figsize=(9, 5))

sns.countplot(
    data=df,
    x='techsupport',
    hue='churn'
)

plt.title('Customer Churn by Tech Support Status')
plt.xlabel('Tech Support Status')
plt.ylabel('Number of Customers')
plt.tight_layout()
plt.savefig('outputs/visualizations/07_tech_support_vs_churn.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

# Churn by senior citizen status
plt.figure(figsize=(8, 5))

sns.countplot(
    data=df,
    x='seniorcitizen',
    hue='churn'
)

plt.title('Customer Churn by Senior Citizen Status')
plt.xlabel('Customer Category')
plt.ylabel('Number of Customers')
plt.xticks([0, 1], ['Non-Senior', 'Senior'])
plt.tight_layout()
plt.savefig('outputs/visualizations/08_senior_citizen_vs_churn.png',
            dpi=300, bbox_inches='tight')
plt.show()
plt.close()

print("\nAll visualizations completed successfully.")
print("Charts saved in outputs/visualizations/")
