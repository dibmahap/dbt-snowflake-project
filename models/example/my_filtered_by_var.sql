{{ config(materialized='view') }}

select
    id,
    name,
    department,
    salary,
    updated_at

from {{ ref('my_employees_model') }}

where 1=1
    and salary >= {{ var('min_salary') }}
    and department = '{{ var('target_department') }}'