{{ config(materialized='view') }}

-- Staging layer: 1:1 with seed, light cleaning only
with source as (

    select * from {{ ref('departments') }}

),

renamed as (

    select
        department_id,
        department_name,
        budget          as department_budget

    from source

)

select * from renamed