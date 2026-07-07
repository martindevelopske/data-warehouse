-- source: GIB.tq_gis.gin_sys_mod_subunits  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsms_code') AS gsms_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsms_gsm_code') AS gsms_gsm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsms_sht_desc') AS gsms_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gsms_desc') AS gsms_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsms_order') AS gsms_order,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsms_scl_code') AS gsms_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_sys_mod_subunits'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
