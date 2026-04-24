{{ config(materialized='view') }}

with source as (
    select * from {{ ref('products') }}
),

renamed as (
    select
        product_id,
        product_name,
        upper(category)                   as category,
        unit_price,
        cost_price,
        unit_price - cost_price           as gross_margin,
        round((unit_price - cost_price)
            / unit_price * 100, 2)        as margin_pct,
        supplier
    from source
)

select * from renamed