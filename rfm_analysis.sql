-- Calculate RFM metrics for each customer
WITH rfm AS (
    SELECT
        customer_id,
        MAX(order_date) AS last_purchase,
        COUNT(*) AS frequency,
        SUM(amount) AS monetary
    FROM customer_orders
    GROUP BY customer_id
),

-- Assign RFM scores
scores AS (
    SELECT
        customer_id,

        -- More recent purchases receive higher scores
        NTILE(5) OVER (ORDER BY last_purchase) AS r_score,

        -- Frequency is scored using business rules
        -- to ensure customers with the same purchase frequency
        -- receive the same score
        CASE
            WHEN frequency = 1 THEN 1
            WHEN frequency = 2 THEN 2
            WHEN frequency = 3 THEN 3
            WHEN frequency = 4 THEN 4
            ELSE 5
        END AS f_score,

        -- Customers are divided into five score groups
        -- based on total revenue
        NTILE(5) OVER (ORDER BY monetary) AS m_score

    FROM rfm
),

-- Combine R, F and M scores into a single RFM score
rfm_scores AS (
    SELECT
        customer_id,
        r_score,
        f_score,
        m_score,
        r_score * 100 + f_score * 10 + m_score AS rfm_score
    FROM scores
)

-- Assign customer segments based on RFM scores
SELECT
    customer_id,
    r_score,
    f_score,
    m_score,
    rfm_score,

    CASE
        WHEN r_score >= 4
         AND f_score >= 4
         AND m_score >= 4
            THEN 'Champion'

        WHEN m_score >= 4
         AND f_score >= 3
            THEN 'Loyal Customer'

        WHEN r_score <= 2
         AND f_score <= 2
            THEN 'At Risk'

        ELSE 'Regular Customer'
    END AS segment

FROM rfm_scores
ORDER BY customer_id;
