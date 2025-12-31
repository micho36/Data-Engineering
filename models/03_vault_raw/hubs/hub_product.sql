{{ dbtvault.hub(
    source_model='stg_raw__products',
    src_pk='product_hk',
    src_nk=['product_id'],
    src_ldts='ldts',
    src_source='record_source'
) }}
