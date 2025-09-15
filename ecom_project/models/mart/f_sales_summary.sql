{{ config(
    materialized='table',
    tags=['fact', 'bi']
) }}

WITH sales_data AS (
    SELECT *
    FROM {{ ref('stg_sales') }}
),
customer_data AS (
    SELECT *
    FROM {{ ref('stg_orders_customers') }}
)

SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    c.state,
    c.country,
    s.product_id,
    s.product_name,
    s.category,
    DATE_TRUNC('day', s.order_date) AS order_day,
    SUM(s.quantity) AS total_quantity,
    SUM(s.total_amount) AS total_sales,
    COUNT(DISTINCT s.order_id) AS total_orders,
    ROUND(SUM(s.total_amount) - (SUM(s.quantity) * MIN(s.price)), 2) AS total_profit
FROM sales_data s
JOIN customer_data c
    ON s.order_id = c.order_id
GROUP BY
    c.customer_id, c.customer_name, c.city, c.state, c.country,
    s.product_id, s.product_name, s.category, order_day
ORDER BY order_day
