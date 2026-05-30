{{ config(materialized = "view", tags = ["staging", "customers"]) }}

SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state,
    UPPER(customer_city) AS customer_city_clean,
    UPPER(customer_state) AS customer_state_clean,
    NOW() AS loaded_at
FROM {{ source("main", "customers") }}
