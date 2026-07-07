-- source: GIB.tq_gis.gin_account_credit_limit  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acl_code')  AS acl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acl_crl_code') AS acl_crl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acl_credit_limit') AS acl_credit_limit,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acl_act_code') AS acl_act_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_account_credit_limit'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
