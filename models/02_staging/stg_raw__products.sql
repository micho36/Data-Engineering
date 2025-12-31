select
  product_id,
  product_name,
  category,

  updated_at as ldts,
  'RAW_PRODUCTS' as record_source,

  sha2(upper(trim(product_id)), 256) as product_hk,

  sha2(
    upper(
      coalesce(trim(product_name), '') || '|' ||
      coalesce(trim(category), '')
    ),
    256
  ) as product_hashdiff

from {{ source('raw','raw_products') }}
