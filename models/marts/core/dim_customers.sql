{{ config(materialized='table') }}

with customers as (
    select * from {{ ref('int_customer_orders') }}
),

final as (
    select
        {{ dbt_utils.generate_surrogate_key(['customer_id']) }}
                                        as customer_key,
        customer_id,
        customer_name,
        customer_country,
        total_orders,
        completed_orders,
        refunded_orders,
        total_spent,
        avg_order_value,
        first_order_date,
        last_order_date,
        case
            when total_spent >= 1000 then 'VIP'
            when total_spent >= 500  then 'Regular'
            else 'New'
        end                             as customer_segment,
        current_timestamp()             as dbt_loaded_at
    from customers
)

select * from final