-- source: GIB.tq_gis.gin_acc_periods  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'acpr_code') AS acpr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acpr_sht_desc') AS acpr_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acpr_type') AS acpr_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acpr_wef') AS acpr_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'acpr_wet') AS acpr_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_acc_periods'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
