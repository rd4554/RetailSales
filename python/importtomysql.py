import pandas as pd
import mysql.connector

# -----------------------------
# Read CSV
# -----------------------------
csv_path = r"D:\RETAIL\dataset\clean_superstore.csv"   # <-- Change if your path is different

df = pd.read_csv(csv_path)

# Convert dates
df["Order Date"] = pd.to_datetime(df["Order Date"]).dt.date
df["Ship Date"] = pd.to_datetime(df["Ship Date"]).dt.date

# Replace NaN with None
df = df.where(pd.notnull(df), None)

# -----------------------------
# Connect to MySQL
# -----------------------------
conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="mysql",      # <-- Replace with your MySQL password
    database="retail_db"
)

cursor = conn.cursor()

# -----------------------------
# Insert Query
# -----------------------------
query = """
INSERT INTO superstore (
Row_ID,
Order_ID,
Order_Date,
Ship_Date,
Ship_Mode,
Customer_ID,
Customer_Name,
Segment,
Country,
City,
State,
Postal_Code,
Region,
Product_ID,
Category,
Sub_Category,
Product_Name,
Sales,
Quantity,
Discount,
Profit,
Year,
Month,
Month_Number,
Quarter,
Shipping_Days,
Profit_Margin
)
VALUES (
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,
%s,%s,%s,%s,%s,%s,%s
)
"""

# -----------------------------
# Prepare Data
# -----------------------------
data = []

for _, row in df.iterrows():

    data.append((
        int(row["Row ID"]),
        row["Order ID"],
        row["Order Date"],
        row["Ship Date"],
        row["Ship Mode"],
        row["Customer ID"],
        row["Customer Name"],
        row["Segment"],
        row["Country"],
        row["City"],
        row["State"],
        int(row["Postal Code"]) if pd.notna(row["Postal Code"]) else None,
        row["Region"],
        row["Product ID"],
        row["Category"],
        row["Sub-Category"],
        row["Product Name"],
        float(row["Sales"]),
        int(row["Quantity"]),
        float(row["Discount"]),
        float(row["Profit"]),
        int(row["Year"]),
        row["Month"],
        int(row["Month Number"]),
        row["Quarter"],
        int(row["Shipping Days"]),
        float(row["Profit Margin %"])
    ))

# -----------------------------
# Batch Insert
# -----------------------------
cursor.executemany(query, data)

conn.commit()

print(f"✅ {cursor.rowcount} rows inserted successfully!")

cursor.close()
conn.close()