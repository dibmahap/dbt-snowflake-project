{{ config(materialized='view') }}

with source as (
    select * from {{ ref('hr_payroll') }}
),

renamed as (
    select
        payroll_id,
        employee_id,
        cast(pay_period as date)             as pay_period,
        base_salary,
        bonus,
        deductions,
        net_pay,
        base_salary + bonus                  as gross_pay,
        round(bonus / nullif(base_salary, 0)
            * 100, 2)                        as bonus_pct
    from source
)

select * from renamed