select
  customer_id,
  full_name,
  email,
  phone,
  customer_segment,

  updated_at as ldts,
  'RAW_CUSTOMERS' as record_source,

  -- Hash Key (HK) for HUB / SAT PK
  sha2(upper(trim(customer_id)), 256) as customer_hk,

  -- Hashdiff for SAT change detection (payload only)
  sha2(
    upper(
      coalesce(trim(full_name), '') || '|' ||
      coalesce(trim(email), '') || '|' ||
      coalesce(trim(phone), '') || '|' ||
      coalesce(trim(customer_segment), '')
    ),
    256
  ) as customer_hashdiff

from {{ source('raw','raw_customers') }}
