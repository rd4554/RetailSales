import pandas as pd
from pathlib import Path

# -------------------------------
# Load cleaned dataset
# -------------------------------
BASE_DIR = Path(__file__).resolve().parent.parent

df = pd.read_csv(
    BASE_DIR / "dataset" / "clean_superstore.csv"
)

print("=" * 60)
print("SUPERSTORE BUSINESS REPORT")
print("=" * 60)

# -------------------------------
# KPIs
# -------------------------------
print("\n----- OVERVIEW -----")

print(f"Total Orders     : {df['Order ID'].nunique():,}")
print(f"Total Customers  : {df['Customer ID'].nunique():,}")
print(f"Total Products   : {df['Product ID'].nunique():,}")

print(f"Total Sales      : ${df['Sales'].sum():,.2f}")
print(f"Total Profit     : ${df['Profit'].sum():,.2f}")

print(f"Average Order Value : ${df['Sales'].mean():.2f}")

# -------------------------------
# Region Performance
# -------------------------------
print("\n----- SALES BY REGION -----")

print(
    df.groupby("Region")["Sales"]
      .sum()
      .sort_values(ascending=False)
)

# -------------------------------
# Category Performance
# -------------------------------
print("\n----- SALES BY CATEGORY -----")

print(
    df.groupby("Category")["Sales"]
      .sum()
      .sort_values(ascending=False)
)

# -------------------------------
# Profit by Category
# -------------------------------
print("\n----- PROFIT BY CATEGORY -----")

print(
    df.groupby("Category")["Profit"]
      .sum()
      .sort_values(ascending=False)
)

# -------------------------------
# Segment
# -------------------------------
print("\n----- SALES BY SEGMENT -----")

print(
    df.groupby("Segment")["Sales"]
      .sum()
      .sort_values(ascending=False)
)

# -------------------------------
# Top States
# -------------------------------
print("\n----- TOP 10 STATES -----")

print(
    df.groupby("State")["Sales"]
      .sum()
      .sort_values(ascending=False)
      .head(10)
)

# -------------------------------
# Top Products
# -------------------------------
print("\n----- TOP 10 PRODUCTS -----")

print(
    df.groupby("Product Name")["Sales"]
      .sum()
      .sort_values(ascending=False)
      .head(10)
)

# -------------------------------
# Worst Products
# -------------------------------
print("\n----- WORST PRODUCTS (LOSS) -----")

print(
    df.groupby("Product Name")["Profit"]
      .sum()
      .sort_values()
      .head(10)
)

# -------------------------------
# Monthly Trend
# -------------------------------
print("\n----- MONTHLY SALES -----")

print(
    df.groupby("Month Number")["Sales"]
      .sum()
)