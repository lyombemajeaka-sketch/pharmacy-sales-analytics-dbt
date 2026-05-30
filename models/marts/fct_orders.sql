{{ config(materialized = "table", tags = ["marts", "orders", "core"]) }}

WITH orders AS (
    SELECT * FROM {{ ref("stg_orders") }}
),
order_items AS (
    SELECT * FROM {{ ref("stg_order_items") }}
),
order_totals AS (
    SELECT
        order_id,
        COUNT(*) AS num_items,
        SUM(quantity) AS total_quantity,
        SUM(item_subtotal) AS order_total_revenue
    FROM order_items
    GROUP BY order_id
)
SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.loaded_at,
    o.order_status,
    ot.num_items,
    ot.total_quantity,
    ot.order_total_revenue,
    CASE WHEN o.order_status = 'delivered' THEN ot.order_total_revenue ELSE 0 END AS recognized_revenue,
    CASE WHEN o.order_status = 'cancelled' THEN 1 ELSE 0 END AS is_cancelled
FROM orders o
LEFT JOIN order_totals ot ON o.order_id = ot.order_id
