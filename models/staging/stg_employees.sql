{{ config(materialized='view') }}

-- Staging layer: 1:1 with source, light cleaning only
with source as (

    select * from {{ ref('my_employees_model') }}

),

renamed as (

    select
        id              as employee_id,
        name            as employee_name,
        department      as department_name,
        salary          as salary_amount,
        updated_at      as updated_at

    from source

)

select * from renamed