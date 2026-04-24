{{ config(materialized='view') }}

with employees as (
    select * from {{ ref('stg_hr_employees') }}
),

departments as (
    select * from {{ ref('stg_hr_departments') }}
),

payroll as (
    select * from {{ ref('stg_hr_payroll') }}
),

final as (
    select
        e.employee_id,
        e.full_name,
        e.email,
        e.job_title,
        e.hire_date,
        e.termination_date,
        e.is_active,
        e.tenure_days,
        e.tenure_years,
        e.location,
        e.manager_id,
        e.salary,
        d.department_name,
        d.department_budget,
        p.pay_period,           -- ← added!
        p.base_salary,
        p.bonus,
        p.deductions,
        p.net_pay,
        p.gross_pay,
        p.bonus_pct,
        round(e.salary / d.department_budget * 100, 2)
                                as salary_pct_of_budget
    from employees e
    left join departments d
        on e.department_id = d.department_id
    left join payroll p
        on e.employee_id = p.employee_id
)

select * from final