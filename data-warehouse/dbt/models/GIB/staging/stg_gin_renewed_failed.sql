-- source: GIB.tq_gis.gin_renewed_failed  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'rf_pol_policy_no') AS rf_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rf_error') AS rf_error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_renewed_failed'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
