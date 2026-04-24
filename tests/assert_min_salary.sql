-- This test FAILS if any salary is below 50000
select *
from {{ ref('my_employees_model') }}
where salary < 50000