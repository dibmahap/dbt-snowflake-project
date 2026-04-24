{{ config(materialized='view') }}

with employees as (
    select * from {{ ref('stg_hr_employees') }}
),

departments as (
    select * from {{ ref('stg_hr_departments') }}
),

final as (
    select
        d.department_name,
        d.department_budget,
        d.location,
        count(e.employee_id)                as total_headcount,
        count(case when e.is_active
            then 1 end)                     as active_headcount,
        count(case when not e.is_active
            then 1 end)                     as terminated_headcount,
        avg(e.salary)                       as avg_salary,
        min(e.salary)                       as min_salary,
        max(e.salary)                       as max_salary,
        sum(e.salary)                       as total_salary_cost,
        avg(e.tenure_years)                 as avg_tenure_years,
        round(sum(e.salary)
            / d.department_budget * 100, 2) as budget_utilization_pct
    from departments d
    left join employees e
        on d.department_id = e.department_id
    group by
        d.department_name,
        d.department_budget,
        d.location
)

select * from final