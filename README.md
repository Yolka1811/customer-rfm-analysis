# Customer RFM Analysis

## Project Overview

This project demonstrates a complete end-to-end customer segmentation workflow using the RFM (Recency, Frequency, Monetary) methodology.

The RFM analysis was first implemented in PostgreSQL. The same business logic was then reproduced and validated in Python (Pandas) to ensure consistent results across different analytical tools. The validated dataset was finally visualized in Power BI through an interactive dashboard.

---

## Dashboard

![RFM Dashboard](images/dashboard.png)

📄 **Interactive dashboard (PDF):** [dashboard.pdf](reports/dashboard.pdf)

---

## Business Problem

An e-commerce company wants to better understand customer purchasing behavior to improve customer retention, optimize marketing campaigns, and increase customer lifetime value.

This project applies the RFM (Recency, Frequency, Monetary) framework to segment customers into business groups and support data-driven marketing decisions.

---

## Key Skills Demonstrated

- Customer segmentation using the RFM methodology
- SQL analytical queries with CTEs and Window Functions
- Data validation using Python (Pandas)
- Business-oriented customer segmentation
- Interactive dashboard development in Power BI
- Data visualization and business reporting

---

## Technologies

- PostgreSQL
- SQL
- Python
- Pandas
- NumPy
- Power BI
- Excel
- Git
- GitHub

---

## Project Structure

```text
customer-rfm-analysis/
│
├── data/
│   ├── customer_orders_dataset.xlsx
│   └── rfm_segments.csv
│
├── sql/
│   └── rfm_analysis.sql
│
├── python/
│   └── rfm_analysis.ipynb
│
├── powerbi/
│   └── rfm_analysis.pbix
│
├── images/
│   └── dashboard.png
│
├── reports/
│   └── dashboard.pdf
│
└── README.md
```

---

## Workflow

1. Load and prepare transactional data
2. Perform the RFM analysis in PostgreSQL
3. Reproduce and validate the SQL results in Python (Pandas)
4. Export the validated RFM dataset
5. Build an interactive Power BI dashboard

---

## Customer Segments

| Segment | Description |
|---------|-------------|
| Champion | Recent, frequent, and high-value customers |
| Loyal Customer | Customers who purchase regularly and generate strong revenue |
| Regular Customer | Customers with average purchasing activity |
| At Risk | Customers who have not purchased recently and require attention |

---

## SQL Highlights

- Common Table Expressions (CTEs)
- Aggregate Functions
- Window Functions (`NTILE`)
- CASE expressions
- RFM score calculation
- Customer segmentation
- Business-friendly segment ordering

---

## Python Highlights

- Load transactional data with Pandas
- Reproduce the SQL RFM logic
- Validate the SQL implementation
- Calculate RFM scores
- Create customer segments using `numpy.select()`
- Export the validated dataset for Power BI

---

## Power BI Dashboard

The dashboard includes:

- Total Revenue
- Total Customers
- Total Orders
- Average Revenue per Customer
- Revenue by Customer Segment
- Customers by Customer Segment
- Orders by Customer Segment
- Revenue Share by Customer Segment

---

## Results

The SQL and Python implementations produced identical RFM scores and customer segments, confirming the consistency of the analytical workflow.

The validated RFM dataset was then used to build an interactive Power BI dashboard for business reporting and visualization.

---

## Business Insights

The analysis revealed several actionable business insights:

- Champion customers generate the largest share of total revenue and should remain the primary focus of loyalty programs.
- Loyal Customers contribute a significant share of revenue and represent strong long-term business value.
- Regular Customers have the potential to become Loyal Customers through targeted marketing campaigns.
- At Risk customers contribute the smallest share of revenue and represent an opportunity for re-engagement and retention campaigns.

---

## Future Improvements

Potential enhancements for this project include:

- Dynamic RFM segmentation based on quantiles
- Cohort analysis
- Customer retention analysis
- Customer Lifetime Value (CLV) estimation
- Automated Power BI data refresh
