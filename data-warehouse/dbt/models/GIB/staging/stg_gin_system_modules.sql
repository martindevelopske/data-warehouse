-- source: GIB.tq_gis.gin_system_modules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsm_code')  AS gsm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsm_sht_desc') AS gsm_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsm_desc') AS gsm_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsm_sys_code') AS gsm_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_system_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
