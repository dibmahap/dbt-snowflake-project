{{ config(materialized='view') }}

with source_employees as (

    select * from {{ source('raw', 'my_employees_model') }}

)

select
    id,
    name,
    department,
    salary
from source_employees