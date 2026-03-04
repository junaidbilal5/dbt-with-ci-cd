-- one big table to connect sale,product and store
--in dbt best is use CTE


with b_sales as (
    select 
    sales_id,
    product_sk,
    customer_sk, 
    {{multiply('unit_price', 'quantity')}} as calculated_gross_amount_macro,   
    payment_method
     from {{ ref('bronze_fact_sales') }}
),


b_products as (
    select 
    product_sk,
    category
    from {{ ref('bronze_dim_product') }}
),
b_customer as (
    select 
     customer_sk,
     gender
    from {{ ref('bronze_dim_customer') }}
),

joined_query(

select
    b_sales.sales_id,
    b_sales.calculated_gross_amount_macro,
    b_sales.payment_method,
    b_products.category,
    b_customer.gender
from b_sales
join b_products on b_sales.product_sk = b_products.product_sk
join b_customer on b_sales.customer_sk = b_customer.customer_sk
)

select 
category,
gender,
sum(calculated_gross_amount_macro) as total_gross_amount

from joined_query

group by
    category,
    gender
order by
    category,
    gender desc



-- we use snapshot for slowly changing dimensions