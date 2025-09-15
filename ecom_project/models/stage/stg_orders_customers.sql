{{ config(
    materialized='table',
    tags=['staging']
) }}

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    c.customer_name,
    c.email,
    c.city,
    c.state,
    c.country
FROM {{ source('raw', 'ORDERS') }} o
JOIN {{ source('raw', 'CUSTOMERS') }} c
    ON o.customer_id = c.customer_id
