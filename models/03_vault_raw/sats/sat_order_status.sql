{{ dbtvault.sat(
    source_model='stg_raw__orders',
    src_pk='order_hk',
    src_hashdiff='order_hashdiff',
    src_payload=['order_date','order_status'],
    src_ldts='ldts',
    src_source='record_source'
) }}
