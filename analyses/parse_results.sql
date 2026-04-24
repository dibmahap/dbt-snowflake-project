-- This shows what dbt tracks for every model run
-- In real pipelines, artifacts are sent to monitoring tools like:
-- DataDog, Monte Carlo, Elementary, re_data

select
    'dim_employees'     as model_name,
    'success'           as status,
    7                   as rows_affected,
    1.23                as execution_time_seconds,
    current_timestamp() as run_at