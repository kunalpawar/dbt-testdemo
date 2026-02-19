{{ config(
    materialized='table'
) }}

SELECT
    customer_id,
    first_name,
    last_name,
    email,
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_spent,
    MAX(order_date) AS last_order_date
FROM {{ ref('int_customer_orders') }}
GROUP BY
    customer_id,
    first_name,
    last_name,
    email
