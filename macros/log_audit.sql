{% macro log_audit(model_name, action, row_count, status) %}
    insert into DBT_SCHEMA.model_audit_log 
        (model_name, action, row_count, run_time, status)
    values (
        '{{ model_name }}',
        '{{ action }}',
        {{ row_count }},
        current_timestamp(),
        '{{ status }}'
    )
{% endmacro %}