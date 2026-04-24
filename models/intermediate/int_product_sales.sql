{{ config(materialized='view') }}

with order_items as (
    select * from {{ ref('stg_order_items') }}
),

products as (
    select * from {{ ref('stg_products') }}
),

final as (
    select
        p.product_id,
        p.product_name,
        p.category,
        p.unit_price,
        p.cost_price,
        p.margin_pct,
        count(oi.order_item_id)             as times_ordered,
        sum(oi.quantity)                    as total_units_sold,
        sum(oi.line_total)                  as total_revenue,
        sum(oi.quantity * p.cost_price)     as total_cost,
        sum(oi.line_total)
            - sum(oi.quantity * p.cost_price) as total_profit
    from products p
    left join order_items oi
        on p.product_id = oi.product_id
    group by
        p.product_id, p.product_name, p.category,
        p.unit_price, p.cost_price, p.margin_pct
)

select * from final