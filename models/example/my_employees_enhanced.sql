{{ config(materialized='view') }}

select
    {{ dbt_utils.generate_surrogate_key(['id', 'department']) }} as surrogate_key,
    id,
    name,
    department,
    salary,
    updated_at

from {{ ref('my_employees_model') }}