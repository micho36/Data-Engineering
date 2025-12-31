select
  order_id,
  customer_id,
  order_date,
  order_status,

  updated_at as ldts,
  'RAW_ORDERS' as record_source,

  sha2(upper(trim(order_id)), 256) as order_hk,
  sha2(upper(trim(customer_id)), 256) as customer_hk,

  sha2(
    upper(
      to_varchar(order_date) || '|' ||
      coalesce(trim(order_status), '')
    ),
    256
  ) as order_hashdiff

from {{ source('raw','raw_orders') }}
