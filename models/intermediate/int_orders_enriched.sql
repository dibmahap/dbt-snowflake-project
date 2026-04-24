{{ config(materialized='view') }}

with orders as (
    select * from {{ ref('stg_orders') }}
),

order_items as (
    select * from {{ ref('stg_order_items') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

order_totals as (
    select
        order_id,
        count(order_item_id)        as item_count,
        sum(quantity)               as total_quantity,
        sum(line_total)             as calculated_total,
        max(discount_pct)           as max_discount_pct
    from order_items
    group by order_id
),

final as (
    select
        o.order_id,
        o.customer_id,
        c.full_name                 as customer_name,
        c.country                   as customer_country,
        o.order_date,
        o.status,
        o.is_completed,
        o.shipping_country,
        ot.item_count,
        ot.total_quantity,
        ot.calculated_total,
        ot.max_discount_pct,
        o.total_amount
    from orders o
    left join customers c
        on o.customer_id = c.customer_id
    left join order_totals ot
        on o.order_id = ot.order_id
)

select * from final