-- source: GIB.tq_gis.gin_pol_schedule_values20192409  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schpv_code') AS schpv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schpv_schv_code') AS schpv_schv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schpv_pol_batch_no') AS schpv_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schpv_value') AS schpv_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schpv_narration') AS schpv_narration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pol_schedule_values20192409'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
