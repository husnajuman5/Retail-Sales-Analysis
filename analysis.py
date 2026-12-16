"""Cleans superstore.csv, runs queries.sql in SQLite and saves charts."""
import sqlite3, pandas as pd, matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

df = pd.read_csv("superstore.csv", encoding="latin-1")
print("rows", len(df), "| blank cells", int(df.isna().sum().sum()),
      "| duplicate rows", int(df.drop(columns="Row ID").duplicated().sum()))
df = df[~df.drop(columns="Row ID").duplicated()]
for c in ["Order Date", "Ship Date"]:
    df[c] = pd.to_datetime(df[c], format="%m/%d/%Y").dt.strftime("%Y-%m-%d")
df.columns = [c.lower().replace(" ", "_").replace("-", "_") for c in df.columns]
db = sqlite3.connect(":memory:")
df.to_sql("orders", db, index=False)

results = {}
for block in open("queries.sql").read().split("-- name: ")[1:]:
    name, sql = block.split("\n", 1)
    results[name] = pd.read_sql(sql, db)
    print("\n##", name); print(results[name].to_string(index=False))

for name, t in results.items():
    if name == "totals":
        continue
    x = t.iloc[:, 0].astype(str)
    plt.figure(figsize=(9, 4.5))
    plt.bar(x, t["profit"], color=["#4B2138" if v >= 0 else "#d9534f" for v in t["profit"]])
    plt.title("Profit by " + name.replace("_", " ")); plt.ylabel("Profit ($)")
    plt.xticks(rotation=30, ha="right"); plt.axhline(0, color="black", lw=.8)
    plt.tight_layout(); plt.savefig(f"charts/{name}.png", dpi=130); plt.close()
