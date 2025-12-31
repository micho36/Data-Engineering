select
  order_id,
  product_id,
  quantity,
  unit_price,

  updated_at as ldts,
  'RAW_ORDER_ITEMS' as record_source,

  sha2(upper(trim(order_id)), 256) as order_hk,
  sha2(upper(trim(product_id)), 256) as product_hk

from {{ source('raw','raw_order_items') }}
