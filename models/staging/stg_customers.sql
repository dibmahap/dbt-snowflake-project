{{ config(materialized='view') }}

with source as (
    select * from {{ ref('customers') }}
),

renamed as (
    select
        customer_id,
        first_name,
        last_name,
        first_name || ' ' || last_name   as full_name,
        lower(email)                      as email,
        upper(country)                    as country,
        city,
        cast(created_at as date)          as created_date
    from source
)

select * from renamed