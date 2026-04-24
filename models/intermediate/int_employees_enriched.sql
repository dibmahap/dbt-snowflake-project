{{ config(materialized='view') }}

-- Intermediate layer: joining staging models
with employees as (

    select * from {{ ref('stg_employees') }}

),

departments as (

    select * from {{ ref('stg_departments') }}

),

enriched as (

    select
        e.employee_id,
        e.employee_name,
        e.department_name,
        e.salary_amount,
        d.department_budget,
        round(e.salary_amount / d.department_budget * 100, 2) as salary_pct_of_budget,
        e.updated_at

    from employees e
    left join departments d
        on e.department_name = d.department_name

)

select * from enriched