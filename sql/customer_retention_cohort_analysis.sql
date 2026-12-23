-- Monthly Customer Retention Cohort Analysis
-- CTE pipeline: first_orders -> customer_activity -> cohort_counts -> cohort_sizes -> retention_pct

WITH first_orders AS (
    SELECT
        customer_id,
        DATE_TRUNC('month', MIN(order_date)) AS cohort_month
    FROM paid_orders_clean
    GROUP BY customer_id
),
customer_activity AS (
    SELECT
        o.customer_id,
        f.cohort_month,
        DATE_TRUNC('month', o.order_date) AS activity_month,
        (EXTRACT(YEAR FROM AGE(DATE_TRUNC('month', o.order_date), f.cohort_month)) * 12
         + EXTRACT(MONTH FROM AGE(DATE_TRUNC('month', o.order_date), f.cohort_month)))::INT AS cohort_index
    FROM paid_orders_clean o
    JOIN first_orders f
        ON o.customer_id = f.customer_id
    GROUP BY
        o.customer_id,
        f.cohort_month,
        DATE_TRUNC('month', o.order_date)
),
cohort_counts AS (
    SELECT
        cohort_month,
        cohort_index,
        COUNT(DISTINCT customer_id) AS active_customers
    FROM customer_activity
    GROUP BY cohort_month, cohort_index
),
cohort_sizes AS (
    SELECT
        cohort_month,
        active_customers AS cohort_size
    FROM cohort_counts
    WHERE cohort_index = 0
),
retention_pct AS (
    SELECT
        c.cohort_month,
        c.cohort_index,
        s.cohort_size,
        c.active_customers,
        ROUND(100.0 * c.active_customers / NULLIF(s.cohort_size, 0), 2) AS retention_rate_pct
    FROM cohort_counts c
    JOIN cohort_sizes s
        ON c.cohort_month = s.cohort_month
)
SELECT
    cohort_month,
    cohort_index,
    cohort_size,
    active_customers,
    retention_rate_pct
FROM retention_pct
ORDER BY cohort_month, cohort_index;
