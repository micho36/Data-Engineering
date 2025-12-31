{{ dbtvault.sat(
    source_model='stg_raw__customers',
    src_pk='customer_hk',
    src_hashdiff='customer_hashdiff',
    src_payload=['full_name','email','phone','customer_segment'],
    src_ldts='ldts',
    src_source='record_source'
) }}
