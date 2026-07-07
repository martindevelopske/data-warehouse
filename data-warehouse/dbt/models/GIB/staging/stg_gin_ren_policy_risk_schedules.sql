-- source: GIB.tq_gis.gin_ren_policy_risk_schedules  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polrs_code') AS polrs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polrs_ipu_code') AS polrs_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'polrs_pol_batch_no') AS polrs_pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'polrs_schedule') AS polrs_schedule,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ren_policy_risk_schedules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
