
  
    

  create  table "novacart"."staging_mart"."fct_orders__dbt_tmp"
  
  
    as
  
  (
    with orders as (
    select * from "novacart"."staging_staging"."stg_orders"
),

customers as (
    select * from "novacart"."staging_staging"."stg_customers"
),

items_rollup as (
    select
        order_id,
        count(*) as line_items_count,
        coalesce(sum(cast(quantity as numeric)), 0) as total_units,
        coalesce(sum(cast(quantity as numeric) * cast(unit_price as numeric)), 0) as items_subtotal
    from "novacart"."staging_staging"."stg_order_items"
    group by order_id
)

select
    o.order_id,
    o.customer_id,
    c.city as customer_city,
    o.ship_city,
    o.order_status,
    o.net_amount,
    o.gst_amount,
    coalesce(o.net_amount, 0) + coalesce(o.gst_amount, 0) as gross_amount,
    o.delivery_days,
    coalesce(i.line_items_count, 0) as line_items_count,
    coalesce(i.total_units, 0) as total_units,
    coalesce(i.items_subtotal, 0) as items_subtotal,
    o._loaded_at
from orders o
left join customers c
    on o.customer_id = c.customer_id
left join items_rollup i
    on o.order_id = i.order_id
  );
  