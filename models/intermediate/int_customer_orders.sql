{{ config(materialized='view') }}

with orders as (
    select * from {{ ref('int_orders_enriched') }}
),

final as (
    select
        customer_id,
        customer_name,
        customer_country,
        count(order_id)                     as total_orders,
        count(case when is_completed
            then 1 end)                     as completed_orders,
        count(case when not is_completed
            then 1 end)                     as refunded_orders,
        sum(case when is_completed
            then calculated_total end)      as total_spent,
        avg(case when is_completed
            then calculated_total end)      as avg_order_value,
        min(order_date)                     as first_order_date,
        max(order_date)                     as last_order_date
    from orders
    group by customer_id, customer_name, customer_country
)

select * from final