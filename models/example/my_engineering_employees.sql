{{ config(materialized='view') }}

select
    id,
    name,
    department,
    salary

from {{ ref('my_employees_model') }}

where department = 'Engineering'