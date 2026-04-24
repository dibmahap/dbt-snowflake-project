{% test is_valid_email(model, column_name) %}

select *
from {{ model }}
where {{ column_name }} not like '%@%.%'

{% endtest %}