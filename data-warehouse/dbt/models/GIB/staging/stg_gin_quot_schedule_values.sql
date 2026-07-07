-- source: GIB.tq_gis.gin_quot_schedule_values  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schqv_code') AS schqv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schqv_schv_code') AS schqv_schv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schqv_qp_code') AS schqv_qp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schqv_value') AS schqv_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schqv_narration') AS schqv_narration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schqv_type') AS schqv_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_quot_schedule_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
