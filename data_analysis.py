
import pandas as pd

# ==================================================
# 1. LOAD ORIGINAL DATASET
# ==================================================

df = pd.read_csv("Dataset/raw_sales.csv", encoding="latin1")

print("\n========== ORIGINAL DATASET ==========")

print("\nFirst 5 Records:")
print(df.head())

print("\nDataset Shape:")
print(df.shape)

print("\nColumn Names:")
print(df.columns.tolist())

print("\nData Types:")
print(df.dtypes)

print("\nDataset Information:")
df.info()

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Rows:")
print(df.duplicated().sum())

print("\nStatistical Summary:")
print(df.describe())


# ==================================================
# 2. DATA QUALITY CHECKS
# ==================================================

print("\n========== DATA QUALITY CHECKS ==========")

order_dates = pd.to_datetime(
    df["Order Date"], format="mixed", errors="coerce"
)

ship_dates = pd.to_datetime(
    df["Ship Date"], format="mixed", errors="coerce"
)

print("\nInvalid Order Dates:")
print(order_dates.isnull().sum())

print("\nInvalid Ship Dates:")
print(ship_dates.isnull().sum())

print("\nNegative Sales:")
print((df["Sales"] < 0).sum())

print("\nNegative Profit Records:")
print((df["Profit"] < 0).sum())

print("\nInvalid Quantities:")
print((df["Quantity"] <= 0).sum())

print("\nDiscount Range:")
print(df["Discount"].min(), "to", df["Discount"].max())

print("\nDuplicate Row IDs:")
print(df["Row ID"].duplicated().sum())

print("\nShipping Date Issues:")
print((ship_dates < order_dates).sum())


# ==================================================
# 3. BASIC BUSINESS ANALYSIS
# ==================================================

print("\n========== BUSINESS ANALYSIS ==========")

print("\nTotal Sales:")
print(df["Sales"].sum())

print("\nTotal Profit:")
print(df["Profit"].sum())

print("\nTotal Orders:")
print(df["Order ID"].nunique())

print("\nTotal Customers:")
print(df["Customer ID"].nunique())

print("\nTotal Quantity Sold:")
print(df["Quantity"].sum())

print("\nAverage Discount:")
print(df["Discount"].mean())

print("\nSales by Category:")
print(df.groupby("Category")["Sales"].sum())

print("\nProfit by Category:")
print(df.groupby("Category")["Profit"].sum())

print("\nSales by Region:")
print(df.groupby("Region")["Sales"].sum())


# ==================================================
# 4. ADVANCED BUSINESS ANALYSIS
# ==================================================

print("\n========== ADVANCED BUSINESS ANALYSIS ==========")

# Sales and Profit by Segment
print("\n--- Sales and Profit by Segment ---")

print(
    df.groupby("Segment")[["Sales", "Profit"]]
    .sum()
    .sort_values(by="Sales", ascending=False)
)


# Profit by Sub-Category
print("\n--- Profit by Sub-Category ---")

print(
    df.groupby("Sub-Category")["Profit"]
    .sum()
    .sort_values()
)


# Top 10 Products by Sales
print("\n--- Top 10 Products by Sales ---")

print(
    df.groupby("Product Name")["Sales"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)


# Monthly Sales Trend
print("\n--- Monthly Sales Trend ---")

monthly_sales = (
    df.groupby(order_dates.dt.to_period("M"))["Sales"]
    .sum()
)

print(monthly_sales)


# ==================================================
# 5. ORIGINAL CSV RECORD COUNT
# ==================================================

print("\n========== ORIGINAL CSV VERIFICATION ==========")

print("Original CSV Records:", len(df))


# ==================================================
# 6. CLEANED CSV VERIFICATION
# ==================================================

# Actual exported filename from your Dataset folder:
# cleaned-sales1.csv

cleaned_df = pd.read_csv("Dataset/cleaned-sales1.csv")

print("\n========== CLEANED CSV VERIFICATION ==========")

print("Cleaned CSV Rows:", cleaned_df.shape[0])

print("Cleaned CSV Columns:", cleaned_df.shape[1])

print(
    "Cleaned CSV Missing Values:",
    cleaned_df.isnull().sum().sum()
)

print("\nFirst 5 Cleaned Records:")
print(cleaned_df.head())


# ==================================================
# 7. RECORD COUNT COMPARISON
# ==================================================

print("\n========== FINAL RECORD COUNT COMPARISON ==========")

print("Original Dataset:", len(df))

print("Cleaned MySQL Export:", len(cleaned_df))

print("Records Difference:", len(df) - len(cleaned_df))

print("\n========== ANALYSIS COMPLETED ==========")
