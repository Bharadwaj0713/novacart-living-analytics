
  create view "novacart"."staging_staging"."stg_customers__dbt_tmp"
    
    
  as (
    with source as (
    select * from raw.customers
),

city_map as (
    select * from "novacart"."staging"."city_map"
)

select
    s.customer_id,
    trim(s.city) as raw_city,
    coalesce(m.city, initcap(trim(s.city)), 'Unknown') as city,
    s._loaded_at
from source s
left join city_map m
    on lower(trim(s.city)) = lower(trim(m.raw_city))
  );