{{ config(materialized='table') }}

-- Marts layer: fact table for finance reporting
with enriched as (

    select * from {{ ref('int_employees_enriched') }}

),

final as (

    select
        department_name,
        count(employee_id)                    as headcount,
        sum(salary_amount)                    as total_salary_cost,
        avg(salary_amount)                    as avg_salary,
        min(salary_amount)                    as min_salary,
        max(salary_amount)                    as max_salary,
        max(department_budget)                as department_budget,
        round(sum(salary_amount) / max(department_budget) * 100, 2) as budget_utilization_pct

    from enriched
    group by department_name

)

select * from final