{{ config(materialized='view') }}

with source as (
    select * from {{ ref('hr_departments') }}
),

renamed as (
    select
        department_id,
        upper(department_name)               as department_name,
        department_head,
        budget                               as department_budget,
        upper(location)                      as location,
        cast(created_at as date)             as created_date
    from source
)

select * from renamed