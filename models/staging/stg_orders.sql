{{ config(materialized='view') }}

with source as (
    select * from {{ ref('orders') }}
),

renamed as (
    select
        order_id,
        customer_id,
        cast(order_date as date)          as order_date,
        lower(status)                     as status,
        upper(shipping_country)           as shipping_country,
        total_amount,
        case
            when lower(status) = 'completed' then true
            when lower(status) = 'refunded'  then false
            else null
        end                               as is_completed
    from source
)

select * from renamed