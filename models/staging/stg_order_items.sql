{{ config(materialized = "view", tags = ["staging", "orders"]) }}

SELECT
    order_id,
    item_id,
    product_id,
    quantity,
    price,
    CAST(quantity AS DECIMAL) * CAST(price AS DECIMAL) AS item_subtotal,
    NOW() AS loaded_at
FROM {{ source("main", "order_items") }}
WHERE quantity > 0 AND price >= 0
ORDER BY order_id, item_id
