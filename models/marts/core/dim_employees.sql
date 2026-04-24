{{ config(materialized='table') }}

-- Marts layer: final dimension table for BI consumption
with enriched as (

    select * from {{ ref('int_employees_enriched') }}

),

final as (

    select
        {{ dbt_utils.generate_surrogate_key(['employee_id', 'department_name']) }} as employee_key,
        employee_id,
        employee_name,
        department_name,
        salary_amount,
        department_budget,
        salary_pct_of_budget,
        updated_at,
        current_timestamp() as dbt_loaded_at

    from enriched

)

select * from final