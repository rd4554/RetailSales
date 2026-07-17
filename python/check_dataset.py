import pandas as pd

df = pd.read_csv(
    "dataset/Sample - Superstore.csv",
    encoding="latin1"
)

print("=" * 50)
print("Shape:")
print(df.shape)

print("\nColumns:")
print(df.columns.tolist())

print("\nData Types:")
print(df.dtypes)

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Rows:")
print(df.duplicated().sum())

print("\nSummary:")
print(df.describe())

print("\nFirst 5 Rows:")
print(df.head())