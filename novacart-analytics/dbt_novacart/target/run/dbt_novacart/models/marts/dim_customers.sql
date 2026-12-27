
  
    

  create  table "novacart"."staging_mart"."dim_customers__dbt_tmp"
  
  
    as
  
  (
    with customers as (
    select * from "novacart"."staging_staging"."stg_customers"
),

orders as (
    select * from "novacart"."staging_staging"."stg_orders"
),

order_rollup as (
    select
        customer_id,
        count(distinct order_id) as total_orders,
        coalesce(sum(net_amount), 0) as total_net_amount,
        coalesce(sum(gst_amount), 0) as total_gst_amount,
        coalesce(sum(net_amount + gst_amount), 0) as total_gross_amount
    from orders
    group by customer_id
)

select
    c.customer_id,
    c.raw_city,
    c.city,
    coalesce(o.total_orders, 0) as total_orders,
    coalesce(o.total_net_amount, 0) as total_net_amount,
    coalesce(o.total_gst_amount, 0) as total_gst_amount,
    coalesce(o.total_gross_amount, 0) as total_gross_amount,
    c._loaded_at
from customers c
left join order_rollup o
    on c.customer_id = o.customer_id
  );
  