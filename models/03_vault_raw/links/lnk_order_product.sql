{{ dbtvault.link(
    source_model='stg_raw__order_items',
    src_pk='order_hk',
    src_fk=['product_hk'],
    src_ldts='ldts',
    src_source='record_source'
) }}
