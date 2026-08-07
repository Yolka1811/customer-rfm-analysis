# Customer segmentation using the RFM framework

## Project Overview

This project demonstrates a complete end-to-end customer segmentation workflow using the RFM (Recency, Frequency, Monetary) methodology.

The RFM analysis was first implemented in PostgreSQL. I rebuilt the same RFM logic in Python to check that it matched the SQL results — it did. Doing it twice in two tools was my way of making sure the segmentation was actually correct, not just plausible-looking. The validated dataset was finally visualized in Power BI through an interactive dashboard.

---

## Dashboard

![RFM Dashboard](images/dashboard.png)

📄 **Interactive dashboard (PDF):** [dashboard.pdf](reports/dashboard.pdf)

---

## Business Problem

An e-commerce company wants to better understand customer purchasing behavior to improve customer retention, optimize marketing campaigns, and increase customer lifetime value.

This project applies the RFM (Recency, Frequency, Monetary) framework to segment customers into meaningful business groups for targeted marketing and customer retention strategies.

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
- DAX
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

## How to Run

### Prerequisites

- PostgreSQL 14+
- Python 3.8+
- Power BI Desktop

Required Python libraries:

```bash
pip install pandas numpy openpyxl
```

---

## Steps

### 1. Clone the repository

```bash
git clone https://github.com/Yolka1811/customer-rfm-analysis.git
cd customer-rfm-analysis
```

### 2. Import the dataset

Import the source dataset:

```text
data/customer_orders_dataset.xlsx
```

into the `customer_orders` table in PostgreSQL using your preferred import method (for example, pgAdmin).

### 3. Run the SQL analysis

Execute:

```bash
psql -d your_database -f sql/rfm_analysis.sql
```

The SQL script calculates:

- Recency
- Frequency
- Monetary
- RFM scores
- Customer segments

### 4. Validate the results in Python

Open and run:

```text
python/rfm_analysis.ipynb
```

The notebook:

- Reproduces the SQL RFM logic
- Validates the SQL implementation
- Calculates RFM scores
- Creates customer segments
- Exports the validated dataset to `data/rfm_segments.csv`

### 5. Open the dashboard

Open:

```text
powerbi/rfm_analysis.pbix
```

If necessary, update the data source connection:

**Transform Data → Data Source Settings**

Then refresh the report.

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

- Champions make up just **20%** of customers but generate **53.5%** of total revenue — a small, high-value group that should be the main focus of retention efforts.
- Loyal customers (**20%** of total customers) generate **23.3%** of total revenue and are a segment that can become a Champion with the right push.
- Regular customers (**25%** of total customers) account for **15.8%** of total revenue and have the potential to become loyal customers through targeted marketing campaigns.
- At-risk customers are the largest group (**35%** of customers) yet contribute only **7.4%** of total revenue — high volume, low value, worth re-engaging but not over-investing in.

---

## Future Improvements

Potential enhancements for this project include:

- Cohort analysis
- Customer retention analysis