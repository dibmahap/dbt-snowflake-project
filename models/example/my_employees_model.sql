{{ config(
    materialized='table',
    pre_hook="{{ log_audit('my_employees_model', 'START', 0, 'RUNNING') }}",
    post_hook="{{ log_audit('my_employees_model', 'END', 7, 'SUCCESS') }}"
) }}

with employees as (

    select 1 as id, 'Alice' as name, 'Engineering' as department, 95000 as salary, current_timestamp() as updated_at
    union all
    select 2, 'Bob', 'Marketing', 62000, current_timestamp()
    union all
    select 3, 'Charlie', 'Engineering', 90000, current_timestamp()
    union all
    select 4, 'Diana', 'HR', 55000, current_timestamp()
    union all
    select 5, 'Eve', 'Marketing', 67000, current_timestamp()
    union all
    select 6, 'Frank', 'Finance', 72000, current_timestamp()
    union all
    select 7, 'Grace', 'Sales', 68000, current_timestamp()

)

select * from employees