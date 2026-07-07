-- source: GIB.tq_gis.gin_web_schedule_values  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_code') AS schv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_narration') AS schv_narration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_value') AS schv_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_scl_code') AS schv_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_agn_agnt_code') AS schv_agn_agnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_bind_code') AS schv_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_type') AS schv_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_prev_schv_code') AS schv_prev_schv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_covt_code') AS schv_covt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_schedule_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
