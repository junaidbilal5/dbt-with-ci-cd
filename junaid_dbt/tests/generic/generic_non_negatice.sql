--select * from table

--select * from {{ ref('bronze_fact_sales') }} where gross_amount < 0 and net_amount < 0


--this is custom geratic test using micro
--it is micro just like funtion of python , it is called micro in jinja 

{% test generic_non_negative (model, column_name) %}


select * from

{{ model }}
 
 where

 {{column_name}} < 0

{% endtest %}

