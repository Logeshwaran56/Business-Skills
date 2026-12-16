# Customer Sentiment & Feedback Intelligence

**Dataset:** 5,000+ Amazon Customer Reviews  
**Tech Stack:** Python (Pandas, NLTK VADER), Power BI  
**Output:** Scored review dataset (`amazon_reviews_scored.csv`) & sentiment distribution insights for stakeholder reporting

---

## Business Problem & Objective
Customer reviews contain high-signal product feedback buried inside unstructured text. The goal was to classify review sentiment systematically at scale (`5,000+` reviews) and structure the results so product and support teams can spot recurring pain points and positive drivers quickly.

## Methodology & Key Findings
* **Sentiment Scoring:** Applied **NLTK VADER** polarity scoring across review text, categorizing compound scores into Positive, Neutral, and Negative buckets.
* **Actionable Insights:** Grouped scored feedback by rating tier and product themes to separate minor friction from critical quality or fulfillment issues.
* **Reporting Readiness:** Exported clean scored fields (`compound_score`, `sentiment_label`) ready for Power BI slicing and executive tracking.

## Files in This Folder
* `04_amazon_sentiment_vader.py` — Python script that cleans review text, computes VADER sentiment scores, prints distribution percentages, and exports scored data for Power BI.
