{{ config(materialized='view') }}

select
    id,
    name,
    department,
    salary,
    {{ cents_to_dollars('salary') }} as salary_in_dollars_test

from {{ ref('my_employees_model') }}

where {{ is_valid_department('department') }}