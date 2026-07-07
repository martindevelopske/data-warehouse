-- source: GIB.tq_gis.tqc_user_systems201902121  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_code') AS usys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_usr_code') AS usys_usr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_sys_code') AS usys_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usys_wef') AS usys_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usys_wet') AS usys_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usys_spost_code') AS usys_spost_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tqc_user_systems201902121'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
