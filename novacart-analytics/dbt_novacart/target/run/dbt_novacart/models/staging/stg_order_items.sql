
  create view "novacart"."staging_staging"."stg_order_items__dbt_tmp"
    
    
  as (
    with source as (
    select * from raw.order_items
)

select
    order_item_id,
    order_id,
    product_id,
    cast(nullif(trim(quantity), '') as numeric(12, 2)) as quantity,
    cast(nullif(trim(unit_price), '') as numeric(12, 2)) as unit_price,
    _loaded_at
from source
  );