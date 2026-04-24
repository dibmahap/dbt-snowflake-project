{{ config(materialized='table') }}

with enriched as (
    select * from {{ ref('int_hr_employees_enriched') }}
),

final as (
    select
        {{ dbt_utils.generate_surrogate_key(['employee_id', 'pay_period']) }}
                                            as payroll_key,
        employee_id,
        full_name,
        department_name,
        job_title,
        location,
        pay_period,
        base_salary,
        bonus,
        deductions,
        gross_pay,
        net_pay,
        bonus_pct,
        salary                              as annual_salary,
        current_timestamp()                 as dbt_loaded_at
    from enriched
    where pay_period is not null
)

select * from final