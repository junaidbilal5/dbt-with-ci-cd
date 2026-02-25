--select * from `dbt-dev`.source.fact_sales



select * from 

    {{ source('source', 'fact_sales') }}

 