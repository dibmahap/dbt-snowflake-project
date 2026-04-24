{{ config(materialized='view') }}

with source as (
    select * from {{ ref('order_items') }}
),

renamed as (
    select
        order_item_id,
        order_id,
        product_id,
        quantity,
        unit_price,
        discount_pct,
        round(unit_price * quantity
            * (1 - discount_pct / 100), 2) as line_total
    from source
)

select * from renamed