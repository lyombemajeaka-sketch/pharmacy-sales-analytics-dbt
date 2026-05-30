{{ config(materialized = "view", tags = ["staging", "orders"]) }}

SELECT
    order_id,
    customer_id,
    CAST(order_date AS DATE) AS order_date,
    order_status,
    NOW() AS loaded_at
FROM {{ source("main", "orders") }}
WHERE customer_id IS NOT NULL
ORDER BY order_id
