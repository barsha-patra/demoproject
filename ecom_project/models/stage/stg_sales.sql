{{ config(
    materialized='table',
    tags=['staging']
) }}

SELECT 
    s.sales_id,
    s.order_id,
    s.product_id,
    s.quantity,
    s.total_amount,
    o.order_date,
    p.product_name,
    p.category,
    p.price
FROM {{ source('raw', 'SALES') }} s
JOIN {{ source('raw', 'ORDERS') }} o 
    ON s.order_id = o.order_id
JOIN {{ source('raw', 'PRODUCTS') }} p 
    ON s.product_id = p.product_id
