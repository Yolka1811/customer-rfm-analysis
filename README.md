# Customer RFM Analysis

Customer segmentation project using **RFM (Recency, Frequency, Monetary) Analysis** implemented with **PostgreSQL**, **Python (Pandas)** and **Power BI**.

The project calculates RFM metrics, assigns customer scores, segments customers based on purchasing behavior, and visualizes the results in an interactive dashboard.

---

## Dashboard

![RFM Dashboard](images/dashboard.png)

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

```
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
└── README.md
```

---

## Workflow

1. Load the customer orders dataset.
2. Calculate RFM metrics:
   - Recency
   - Frequency
   - Monetary
3. Assign RFM scores.
4. Calculate the combined RFM score.
5. Segment customers into business groups.
6. Export the segmented customers to CSV.
7. Build an interactive Power BI dashboard.

---

## Customer Segments

| Segment | Description |
|---------|-------------|
| Champion | Recent, frequent and high-value customers |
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

---

## Python Highlights

- Data loading with Pandas
- Data aggregation using `groupby()`
- RFM score calculation
- Customer segmentation using `numpy.select()`
- Exporting results to CSV

---

## Power BI Dashboard

The dashboard includes:

- Total Revenue
- Total Customers
- Total Orders
- Average Revenue per Customer
- Revenue by Product Category
- Revenue by Customer Segment
- Orders by Customer Segment
- Customers by Segment
- Payment Method Filter

---

## Results

Both SQL and Python implementations produce identical RFM scores and customer segmentation results, ensuring consistency across different analytical tools.

The generated dataset is used as the source for the Power BI dashboard.

## Business Insights

- Champions generate the highest revenue.
- Loyal Customers contribute a significant share of total revenue.
- At Risk customers have the lowest purchase frequency and spending.
- Customer segmentation helps identify retention and marketing opportunities.