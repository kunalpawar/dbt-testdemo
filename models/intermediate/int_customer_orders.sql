{{ config(
    materialized='view'
) }}

SELECT
    o.order_id,
    o.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    o.order_date,
    o.total_amount,
    o.status
FROM {{ ref('stg_orders') }} o
JOIN {{ ref('stg_customer') }} c
    ON o.customer_id = c.customer_id
