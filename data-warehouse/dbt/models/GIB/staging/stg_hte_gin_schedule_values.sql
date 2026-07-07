-- source: GIB.tq_gis.hte_gin_schedule_values  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_agn_agnt_code') AS schv_agn_agnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_bind_code') AS schv_bind_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_code') AS schv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_organization_code') AS schv_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_prev_schv_code') AS schv_prev_schv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_scl_code') AS schv_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_version') AS schv_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_narration') AS schv_narration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_period') AS schv_period,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_type') AS schv_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_value') AS schv_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'hte_gin_schedule_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
