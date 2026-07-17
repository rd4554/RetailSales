import pandas as pd
from pathlib import Path

# -------------------------------
# Load dataset
# -------------------------------
BASE_DIR = Path(__file__).resolve().parent.parent

df = pd.read_csv(
    BASE_DIR / "dataset" / "Sample - Superstore.csv",
    encoding="latin1"
)

# -------------------------------
# Convert dates
# -------------------------------
df["Order Date"] = pd.to_datetime(df["Order Date"])
df["Ship Date"] = pd.to_datetime(df["Ship Date"])

# -------------------------------
# Create useful columns
# -------------------------------
df["Year"] = df["Order Date"].dt.year
df["Month"] = df["Order Date"].dt.month_name()
df["Month Number"] = df["Order Date"].dt.month
df["Quarter"] = df["Order Date"].dt.quarter

# Shipping Time
df["Shipping Days"] = (
    df["Ship Date"] - df["Order Date"]
).dt.days

# Profit Margin
df["Profit Margin %"] = (
    df["Profit"] / df["Sales"]
) * 100

# Replace infinity values
df["Profit Margin %"] = df["Profit Margin %"].replace(
    [float("inf"), float("-inf")],
    0
)

# -------------------------------
# Save cleaned dataset
# -------------------------------
output_path = BASE_DIR / "dataset" / "clean_superstore.csv"

df.to_csv(output_path, index=False)

print("Cleaned dataset saved!")
print(output_path)

print(df.head())