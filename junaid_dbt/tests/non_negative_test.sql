--Select *
--from {{ source('source', 'fact_sales') }}
--where unit_price > 1
-- wrap function abbrivation of referrance.
 


Select *
from {{ ref('bronze_fact_sales') }}
where gross_amount < 0 and net_amount < 0


