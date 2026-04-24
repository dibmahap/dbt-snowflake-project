{{ config(materialized='view') }}

with source as (
    select * from {{ ref('hr_employees') }}
),

renamed as (
    select
        employee_id,
        first_name,
        last_name,
        first_name || ' ' || last_name      as full_name,
        lower(email)                         as email,
        department_id,
        job_title,
        cast(hire_date as date)              as hire_date,
        case
            when cast(termination_date as date) = '9999-12-31'
            then null
            else cast(termination_date as date)
        end                                  as termination_date,
        salary,
        manager_id,
        upper(location)                      as location,

        -- derived fields
        case
            when cast(termination_date as date) = '9999-12-31'
            then true
            else false
        end                                  as is_active,

        datediff('day',
            cast(hire_date as date),
            case
                when cast(termination_date as date) = '9999-12-31'
                then current_date()
                else cast(termination_date as date)
            end)                             as tenure_days,

        round(datediff('day',
            cast(hire_date as date),
            case
                when cast(termination_date as date) = '9999-12-31'
                then current_date()
                else cast(termination_date as date)
            end) / 365, 1)                   as tenure_years

    from source
)

select * from renamed