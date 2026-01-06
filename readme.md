# Objective
Analyse how often customers return, time gaps between orders, and retention-based segmentation.

# Problems I faced
- I was unsure about the window functions so learned how to use them before starting to calculate time gap between customer orders

# Motivation
Customer retention is a key driver of revenue. Understanding return frequency and purchase gaps helps identify loyal and high-value customers.


# Research Questions
- What is the typical gap between consecutive orders?
- Which customers are high-value and/or loyal?
- How do order frequency and total spend correlate?

# Methodology
- Calculated time gaps using window functions (LAG)
- Aggregated customer-level metrics (total orders, total spend)
- Segmented customers into One-Time, Loyal, High Value, Occasional

# Key Findings
- Most customers are one-time buyers
- Short inter-order gaps are concentrated in high-spending customers
- Frequency correlates positively with spend for a small subset of users

# Limitations
- Negative quantity / refund entries ignored
- Dataset missing demographic features

# Next Steps
- Extend analysis to include product-level retention
- Explore predictive modeling for customer churn