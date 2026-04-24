{{ config(materialized='table') }}

with headcount as (
    select * from {{ ref('int_headcount_by_dept') }}
),

final as (
    select
        {{ dbt_utils.generate_surrogate_key(['department_name']) }}
                                            as dept_key,
        department_name,
        location,
        department_budget,
        total_headcount,
        active_headcount,
        terminated_headcount,
        round(terminated_headcount * 100.0
            / nullif(total_headcount, 0), 2) as attrition_rate_pct,
        avg_salary,
        min_salary,
        max_salary,
        total_salary_cost,
        avg_tenure_years,
        budget_utilization_pct,
        case
            when budget_utilization_pct >= 90 then 'Over Budget'
            when budget_utilization_pct >= 70 then 'On Track'
            else 'Under Budget'
        end                                 as budget_status,
        current_timestamp()                 as dbt_loaded_at
    from headcount
)

select * from final