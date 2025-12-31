{{ dbtvault.sat(
    source_model='stg_raw__products',
    src_pk='product_hk',
    src_hashdiff='product_hashdiff',
    src_payload=['product_name','category'],
    src_ldts='ldts',
    src_source='record_source'
) }}
