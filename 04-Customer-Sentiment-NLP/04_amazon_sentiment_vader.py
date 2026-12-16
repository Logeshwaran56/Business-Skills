"""
Project 4: Customer Sentiment & Feedback Intelligence (5,000+ Amazon Reviews)
Tech Stack: Python, Pandas, NLTK (VADER), Power BI Export
Author: Logeshwaran M | github.com/Logeshwaran56/Business-Skills
"""

import pandas as pd
import nltk
from nltk.sentiment.vader import SentimentIntensityAnalyzer


def classify_sentiment(compound_score: float) -> str:
    if compound_score >= 0.05:
        return "Positive"
    elif compound_score <= -0.05:
        return "Negative"
    return "Neutral"


def run_sentiment_pipeline(input_csv: str, output_csv: str = "amazon_reviews_scored.csv") -> None:
    nltk.download("vader_lexicon", quiet=True)
    sia = SentimentIntensityAnalyzer()

    df = pd.read_csv(input_csv).dropna(subset=["review_text"]).copy()
    df["compound_score"] = df["review_text"].astype(str).apply(
        lambda txt: sia.polarity_scores(txt)["compound"]
    )
    df["sentiment_label"] = df["compound_score"].apply(classify_sentiment)

    summary = df["sentiment_label"].value_counts(normalize=True).mul(100).round(2)
    print("=== SENTIMENT DISTRIBUTION (%) ===")
    print(summary)

    # Export clean scored dataset for Power BI dashboard ingestion
    df.to_csv(output_csv, index=False)
    print(f"Saved Power BI dataset to {output_csv} ({len(df)} reviews).")


if __name__ == "__main__":
    run_sentiment_pipeline("amazon_customer_reviews.csv")
