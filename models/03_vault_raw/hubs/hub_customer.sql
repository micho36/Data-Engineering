{{ dbtvault.hub(
    source_model='stg_raw__customers',
    src_pk='customer_hk',
    src_nk=['customer_id'],
    src_ldts='ldts',
    src_source='record_source'
) }}
