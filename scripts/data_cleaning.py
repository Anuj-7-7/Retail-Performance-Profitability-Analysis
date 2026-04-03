import pandas as pd

# Load dataset
file_path = "data/raw/superstore.csv"
df = pd.read_csv(file_path, encoding='latin1')

print("Initial Shape:", df.shape)

# -----------------------------
# 1. Drop useless column
# -----------------------------
df = df.loc[:, ~df.columns.str.contains('^Unnamed|è')]
# -----------------------------
# 2. Rename columns (clean names)
# -----------------------------
df.columns = df.columns.str.replace('.', '_', regex=False)

# -----------------------------
# 3. Convert dates
# -----------------------------
df['Order_Date'] = pd.to_datetime(df['Order_Date'])
df['Ship_Date'] = pd.to_datetime(df['Ship_Date'])

# -----------------------------
# 4. Check missing values
# -----------------------------
print("\nMissing Values:")
print(df.isnull().sum())

# -----------------------------
# 5. Create new column (IMPORTANT)
# -----------------------------
# Safe profit margin calculation
df['Profit_Margin'] = df['Profit'] / df['Sales']

# Handle infinite / NaN values
df['Profit_Margin'] = df['Profit_Margin'].replace([float('inf'), -float('inf')], 0)
df['Profit_Margin'] = df['Profit_Margin'].fillna(0)
# -----------------------------
# 6. Final shape
# -----------------------------
print("\nFinal Shape:", df.shape)

# -----------------------------
# 7. Save cleaned data
# -----------------------------
df.to_csv("data/processed/superstore_cleaned.csv", index=False, encoding='utf-8')
print("\nCleaned data saved successfully!")