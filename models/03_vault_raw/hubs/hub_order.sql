{{ dbtvault.hub(
    source_model='stg_raw__orders',
    src_pk='order_hk',
    src_nk=['order_id'],
    src_ldts='ldts',
    src_source='record_source'
) }}
