{{ config(materialized='table') }}

with products as (
    select * from {{ ref('int_product_sales') }}
),

final as (
    select
        {{ dbt_utils.generate_surrogate_key(['product_id']) }}
                                        as product_key,
        product_id,
        product_name,
        category,
        unit_price,
        cost_price,
        margin_pct,
        times_ordered,
        total_units_sold,
        total_revenue,
        total_cost,
        total_profit,
        case
            when total_units_sold >= 5 then 'Best Seller'
            when total_units_sold >= 3 then 'Popular'
            else 'Slow Mover'
        end                             as sales_category,
        current_timestamp()             as dbt_loaded_at
    from products
)

select * from final