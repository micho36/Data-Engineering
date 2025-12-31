{{ dbtvault.link(
    source_model='stg_raw__orders',
    src_pk='order_hk',
    src_fk=['customer_hk'],
    src_ldts='ldts',
    src_source='record_source'
) }}
