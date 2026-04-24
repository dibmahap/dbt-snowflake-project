{{ config(
    materialized='incremental',
    unique_key='id'
) }}

select
    id,
    name,
    department,
    salary,
    updated_at

from {{ ref('my_employees_model') }}

{% if is_incremental() %}
    where updated_at > (select max(updated_at) from {{ this }})
{% endif %}