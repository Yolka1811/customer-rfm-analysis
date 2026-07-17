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
        NTILE(5) OVER (ORDER BY last_purchase) AS r_score,
        CASE
            WHEN frequency <= 2 THEN 1
            WHEN frequency <= 4 THEN 2
            WHEN frequency <= 6 THEN 3
            WHEN frequency <= 8 THEN 4
            ELSE 5
        END AS f_score,
        NTILE(5) OVER (ORDER BY monetary) AS m_score
    FROM rfm
),

-- Calculate combined RFM score
rfm_scores AS (
    SELECT
        customer_id,
        r_score,
        f_score,
        m_score,
        r_score * 100 + f_score * 10 + m_score AS rfm_score
    FROM scores
),

-- Assign customer segments
segmented_customers AS (
    SELECT
        customer_id,
        r_score,
        f_score,
        m_score,
        rfm_score,
        CASE
            WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
                THEN 'Champion'
            WHEN m_score >= 4 AND f_score >= 3
                THEN 'Loyal Customer'
            WHEN r_score <= 2 AND f_score <= 2
                THEN 'At Risk'
            ELSE 'Regular Customer'
        END AS segment
    FROM rfm_scores
),

-- Add custom segment order for Power BI
final_result AS (
    SELECT
        customer_id,
        r_score,
        f_score,
        m_score,
        rfm_score,
        segment,
        CASE
            WHEN segment = 'Champion' THEN 1
            WHEN segment = 'Loyal Customer' THEN 2
            WHEN segment = 'Regular Customer' THEN 3
            WHEN segment = 'At Risk' THEN 4
        END AS segment_order
    FROM segmented_customers
)

SELECT
    customer_id,
    r_score,
    f_score,
    m_score,
    rfm_score,
    segment,
    segment_order
FROM final_result
ORDER BY segment_order, customer_id;