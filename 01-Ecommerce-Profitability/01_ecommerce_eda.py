"""
Project 1: E-Commerce Profitability & Sales Optimization (Python EDA)
Dataset: 10,000+ Superstore / E-Commerce transactional records
Objective: Quantify discount-driven margin erosion and identify loss-making SKUs.
Author: Logeshwaran M | github.com/Logeshwaran56/Business-Skills
"""

import pandas as pd


def load_and_clean(filepath: str) -> pd.DataFrame:
    df = pd.read_csv(filepath, encoding="latin1")
    df.columns = [c.strip().lower().replace(" ", "_").replace("-", "_") for c in df.columns]
    df["order_date"] = pd.to_datetime(df["order_date"], errors="coerce")
    df = df.drop_duplicates(subset=["row_id"]) if "row_id" in df.columns else df.drop_duplicates()
    df["profit_margin_pct"] = (df["profit"] / df["sales"].replace(0, pd.NA)) * 100
    return df


def analyze_margin_leakage(df: pd.DataFrame) -> None:
    bins = [-0.01, 0.0, 0.20, 0.40, 1.0]
    labels = ["0% (Full Price)", "1-20%", "21-40%", ">40% Heavy"]
    df["discount_band"] = pd.cut(df["discount"], bins=bins, labels=labels)

    band_summary = (
        df.groupby("discount_band", observed=False)
        .agg(
            orders=("order_id", "nunique"),
            total_sales=("sales", "sum"),
            total_profit=("profit", "sum"),
        )
        .assign(margin_pct=lambda x: (x["total_profit"] / x["total_sales"]) * 100)
        .round(2)
    )

    loss_subcats = (
        df.groupby(["category", "sub_category"])
        .agg(total_sales=("sales", "sum"), total_profit=("profit", "sum"), avg_discount=("discount", "mean"))
        .query("total_profit < 0")
        .sort_values("total_profit")
        .round(2)
    )

    print("=== PROFITABILITY BY DISCOUNT BAND ===")
    print(band_summary)
    print("\n=== NEGATIVE-PROFIT SUB-CATEGORIES ===")
    print(loss_subcats)


if __name__ == "__main__":
    # Update path to local Superstore CSV when running
    df_orders = load_and_clean("superstore_sales.csv")
    analyze_margin_leakage(df_orders)
