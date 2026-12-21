"""TWDP Python project: orders analysis with pandas, Matplotlib and Seaborn.
Data: orders_public.csv, coursework data with emails removed and
customer names anonymised. Cancelled orders are flagged, not hidden.
"""
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv("orders_public.csv")
df["Order Date"] = pd.to_datetime(df["Order Date"], dayfirst=True, errors="coerce")
print(df.shape)
print(df.isna().sum())
print("Recorded revenue", df["Total Revenue"].sum())
print(df.groupby("Region")["Total Revenue"].sum().sort_values(ascending=False))
print(df.groupby("Category")["Total Revenue"].sum().sort_values(ascending=False))
print(df["Status Cleaned"].value_counts())

sns.set_theme(style="whitegrid")
fig, axes = plt.subplots(1, 3, figsize=(15, 4))
df.groupby("Region")["Total Revenue"].sum().sort_values().plot.barh(ax=axes[0], title="Revenue by region")
df.groupby("Category")["Total Revenue"].sum().sort_values().plot.barh(ax=axes[1], title="Revenue by category")
sns.countplot(data=df, y="Status Cleaned", ax=axes[2])
axes[2].set_title("Orders by status")
plt.tight_layout()
plt.savefig("orders_charts.png", dpi=150)
