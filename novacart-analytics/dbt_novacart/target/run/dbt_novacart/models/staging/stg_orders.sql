
  create view "novacart"."staging_staging"."stg_orders__dbt_tmp"
    
    
  as (
    with source as (
    select * from raw.orders
)

select
    order_id,
    customer_id,
    nullif(trim(ship_city), '') as ship_city,
    upper(trim(coalesce(order_status, 'UNKNOWN'))) as order_status,
    cast(nullif(trim(net_amount), '') as numeric(12, 2)) as net_amount,
    cast(nullif(trim(gst_amount), '') as numeric(12, 2)) as gst_amount,
    case when lower(trim(delivery_days)) in ('', 'nan', 'null', 'none') or delivery_days is null then null else cast(cast(trim(delivery_days) as numeric) as integer) end as delivery_days,
    _loaded_at
from source
  );