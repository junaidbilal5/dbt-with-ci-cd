--we can add config area
-- which is 3rd way call block 
--and have 1st priority


{{ 
    config(materialized = 'view') 
}}


select * from 

    {{ source('source', 'dim_store') }}

 