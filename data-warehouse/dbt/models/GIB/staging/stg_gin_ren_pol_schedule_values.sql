-- source: GIB.tq_gis.gin_ren_pol_schedule_values  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schpv_code') AS schpv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schpv_schv_code') AS schpv_schv_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'schpv_pol_batch_no') AS schpv_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schpv_value') AS schpv_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'schpv_narration') AS schpv_narration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'gin_ren_pol_schedule_values'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
