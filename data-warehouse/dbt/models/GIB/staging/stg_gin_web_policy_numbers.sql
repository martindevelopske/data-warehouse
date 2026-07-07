-- source: GIB.tq_gis.gin_web_policy_numbers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpoln_code') AS wpoln_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpoln_policy_no') AS wpoln_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpoln_pro_code') AS wpoln_pro_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wpoln_clnt_code') AS wpoln_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpoln_wef') AS wpoln_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpoln_wet') AS wpoln_wet,
  JSONExtractString(if(op = 'd', before_data, after_data), 'wpoln_created_at') AS wpoln_created_at,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'wopln_agn_code') AS wopln_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_policy_numbers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
