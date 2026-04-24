{{ config(materialized='table') }}

with orders as (
    select * from {{ ref('int_orders_enriched') }}
),

customers as (
    select * from {{ ref('dim_customers') }}
),

final as (
    select
        {{ dbt_utils.generate_surrogate_key(['order_id']) }}
                                        as order_key,
        o.order_id,
        c.customer_key,
        o.customer_id,
        o.customer_name,
        o.customer_country,
        o.order_date,
        o.status,
        o.is_completed,
        o.shipping_country,
        o.item_count,
        o.total_quantity,
        o.calculated_total,
        o.max_discount_pct,
        o.total_amount,
        current_timestamp()             as dbt_loaded_at
    from orders o
    left join customers c
        on o.customer_id = c.customer_id
)

select * from final