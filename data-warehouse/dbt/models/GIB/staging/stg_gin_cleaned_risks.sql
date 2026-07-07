-- source: GIB.tq_gis.gin_cleaned_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rsk_ipu_id') AS rsk_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rsk_pol_policy_no') AS rsk_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error')    AS error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cleaned_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
