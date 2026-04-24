{{ config(materialized='view') }}

select
    e.id,
    e.name,
    e.department,
    e.salary,
    d.budget as department_budget,
    round(e.salary / d.budget * 100, 2) as salary_pct_of_budget

from {{ ref('my_employees_model') }} e
left join {{ ref('departments') }} d
    on e.department = d.department_name