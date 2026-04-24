-- Ad-hoc analysis: salary distribution by department
-- This won't create a table/view, just compiles the SQL

with dept_stats as (

    select
        department_name,
        count(employee_id)              as headcount,
        avg(salary_amount)              as avg_salary,
        min(salary_amount)              as min_salary,
        max(salary_amount)              as max_salary,
        sum(salary_amount)              as total_salary,
        max(department_budget)          as budget,
        round(sum(salary_amount) / max(department_budget) * 100, 2) as budget_used_pct

    from {{ ref('int_employees_enriched') }}
    group by department_name

)

select
    department_name,
    headcount,
    avg_salary,
    min_salary,
    max_salary,
    total_salary,
    budget,
    budget_used_pct,
    case
        when budget_used_pct >= 90 then '🔴 Critical'
        when budget_used_pct >= 70 then '🟡 Warning'
        else '🟢 Healthy'
    end as budget_status

from dept_stats
order by budget_used_pct desc