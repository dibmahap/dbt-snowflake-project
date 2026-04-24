{{ config(materialized='table') }}

with enriched as (
    select * from {{ ref('int_hr_employees_enriched') }}
),

final as (
    select
        {{ dbt_utils.generate_surrogate_key(['employee_id']) }}
                                            as employee_key,
        employee_id,
        full_name,
        email,
        job_title,
        department_name,
        location,
        hire_date,
        termination_date,
        is_active,
        tenure_days,
        tenure_years,
        salary,
        salary_pct_of_budget,

        -- seniority band
        case
            when tenure_years >= 5  then 'Senior'
            when tenure_years >= 2  then 'Mid-level'
            else 'Junior'
        end                                 as seniority_band,

        -- salary band
        case
            when salary >= 120000   then 'Executive'
            when salary >= 90000    then 'Senior'
            when salary >= 70000    then 'Mid'
            else 'Junior'
        end                                 as salary_band,

        manager_id,
        current_timestamp()                 as dbt_loaded_at

    from enriched
)

select * from final