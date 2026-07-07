-- source: GIB.tq_gis.gin_yr_pro_brn_seq_used  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypbu_code') AS ypbu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypbu_ypb_code') AS ypbu_ypb_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypbu_acc_code') AS ypbu_acc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypbu_serial') AS ypbu_serial,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ypbu_brn_code') AS ypbu_brn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ypbu_pol_date') AS ypbu_pol_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_yr_pro_brn_seq_used'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
