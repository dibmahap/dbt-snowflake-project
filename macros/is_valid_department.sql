{% macro is_valid_department(column_name) %}
    {{ column_name }} in ('Engineering', 'Marketing', 'HR', 'Finance', 'Sales')
{% endmacro %}