-- source: GIB.tq_gis.gin_sys_subunits_options  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsso_code') AS gsso_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsso_gsmsd_code') AS gsso_gsmsd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsso_option_name') AS gsso_option_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsso_option_desc') AS gsso_option_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsso_order') AS gsso_order,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsso_type') AS gsso_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sys_subunits_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
