-- source: GIB.tq_gis.gin_schedule_values  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_code') AS schv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_narration') AS schv_narration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_value') AS schv_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_scl_code') AS schv_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_agn_agnt_code') AS schv_agn_agnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_bind_code') AS schv_bind_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_type') AS schv_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_prev_schv_code') AS schv_prev_schv_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_mandatory') AS schv_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_version') AS schv_version,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schv_period') AS schv_period,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_organization_code') AS schv_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schv_item_no') AS schv_item_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'gin_schedule_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
