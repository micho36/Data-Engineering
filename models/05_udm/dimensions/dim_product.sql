with ranked as (
  select
    product_id,
    product_name,
    category,
    ldts,
    row_number() over (partition by product_id order by ldts desc) as rn
  from {{ ref('stg_raw__products') }}
)
select
  product_id,
  product_name,
  category
from ranked
where rn = 1
