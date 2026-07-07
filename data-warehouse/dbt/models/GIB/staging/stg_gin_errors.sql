-- source: GIB.tq_gis.gin_errors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_code')  AS err_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_sys_msg') AS err_sys_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_msg')  AS err_msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
