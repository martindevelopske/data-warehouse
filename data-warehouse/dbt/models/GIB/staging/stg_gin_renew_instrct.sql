-- source: GIB.tq_gis.gin_renew_instrct  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ren_code')  AS ren_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ren_batch_no') AS ren_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ren_policy_no') AS ren_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ren_agn_code') AS ren_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ren_prp_code') AS ren_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ren_user') AS ren_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ren_status') AS ren_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_renew_instrct'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
