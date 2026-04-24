{{ config(materialized='table') }}

with orders as (
    select * from {{ ref('fct_orders') }}
),

final as (
    select
        order_date,
        customer_country,
        count(order_id)                 as total_orders,
        count(case when is_completed
            then 1 end)                 as completed_orders,
        sum(case when is_completed
            then calculated_total end)  as total_revenue,
        avg(case when is_completed
            then calculated_total end)  as avg_order_value,
        sum(case when not is_completed
            then calculated_total end)  as refunded_amount,
        count(distinct customer_id)     as unique_customers
    from orders
    group by order_date, customer_country
)

select * from final