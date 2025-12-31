select
  oi.order_id,
  o.customer_id,
  oi.product_id,
  o.order_date,
  o.order_status,

  oi.quantity,
  oi.unit_price,
  (oi.quantity * oi.unit_price) as line_amount
from {{ ref('stg_raw__order_items') }} oi
join {{ ref('stg_raw__orders') }} o
  on oi.order_id = o.order_id
