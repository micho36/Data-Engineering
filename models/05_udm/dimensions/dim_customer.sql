with ranked as (
  select
    customer_id,
    full_name,
    email,
    phone,
    customer_segment,
    ldts,
    row_number() over (partition by customer_id order by ldts desc) as rn
  from {{ ref('stg_raw__customers') }}
)
select
  customer_id,
  full_name,
  email,
  phone,
  customer_segment
from ranked
where rn = 1
