
import pandas as pd
import os

# Load the dataset
df = pd.read_csv('../data/WA_Fn-UseC_-Telco-Customer-Churn.csv')

print("Original dataset:")
print(df.head())

# Clean column names
df.columns = (
    df.columns.str.strip()
    .str.lower()
    .str.replace(" ", "_", regex=False)
)

# Convert TotalCharges to numeric
df['totalcharges'] = pd.to_numeric(df['totalcharges'], errors='coerce')

print("\nMissing values:")
print(df.isnull().sum())

# Check records with missing TotalCharges
print("\nRecords with missing TotalCharges:")
print(df[df['totalcharges'].isnull()])

# Fill missing TotalCharges with 0
df['totalcharges'] = df['totalcharges'].fillna(0)

print("\nRemaining missing TotalCharges:", df['totalcharges'].isnull().sum())

# Remove duplicate customer records
duplicate_ids = df['customerid'].duplicated().sum()
print("\nDuplicate customer IDs:", duplicate_ids)

df = df.drop_duplicates(subset='customerid')

print("Dataset shape after removing duplicates:", df.shape)

# Convert churn values into 1 and 0
df['churn_flag'] = df['churn'].map({'Yes': 1, 'No': 0})

print("\nChurn flag:")
print(df[['churn', 'churn_flag']].head())

# Group customers based on tenure
df['tenure_group'] = pd.cut(
    df['tenure'],
    bins=[-1, 12, 24, 48, 72],
    labels=['0-12 Months', '13-24 Months', '25-48 Months', '49-72 Months']
)

print("\nTenure groups:")
print(df[['tenure', 'tenure_group']].head(10))

# Save the cleaned dataset
os.makedirs('data/processed', exist_ok=True)

df.to_csv('data/processed/telco_churn_cleaned.csv', index=False)

print("\nCleaned dataset saved successfully!")
print("Final dataset shape:", df.shape)
