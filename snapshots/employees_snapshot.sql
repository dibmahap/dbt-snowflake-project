{% snapshot employees_snapshot %}

{{
    config(
        target_schema='DBT_SCHEMA',
        unique_key='id',
        strategy='check',
        check_cols=['salary', 'department']
    )
}}

select * from {{ ref('my_employees_model') }}

{% endsnapshot %}