{{ config(
    materialized='view'
) }}

SELECT
    order_id,
    customer_id,
    order_date,
    total_amount,
    status
FROM {{ source('databricks_catalog', 'orders') }}
