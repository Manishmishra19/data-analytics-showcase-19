

import pandas as pd

# Load the dataset
df = pd.read_csv('../data/WA_Fn-UseC_-Telco-Customer-Churn.csv')

# Check and convert TotalCharges to numeric
df['TotalCharges'] = pd.to_numeric(df['TotalCharges'], errors='coerce')

print("Missing values in TotalCharges:", df['TotalCharges'].isnull().sum())

# Fill blank TotalCharges with 0
df['TotalCharges'] = df['TotalCharges'].fillna(0)

# Check the dataset
print("\nFirst 5 rows:")
print(df.head())

print("\nDataset shape:")
print(df.shape)

print("\nColumn names:")
print(df.columns.tolist())

print("\nColumn data types and information:")
df.info()

print("\nStatistical summary:")
print(df.describe(include='all'))

print("\nMissing values in each column:")
print(df.isnull().sum())

print("\nDuplicate records:", df.duplicated().sum())
