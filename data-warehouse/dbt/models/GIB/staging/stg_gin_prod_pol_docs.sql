-- source: GIB.tq_gis.gin_prod_pol_docs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ppd_name') AS ppd_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ppd_pro_code') AS ppd_pro_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ppd_default') AS ppd_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ppd_wef')  AS ppd_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ppd_wet')  AS ppd_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ppd_scls_precedence') AS ppd_scls_precedence,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_prod_pol_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
