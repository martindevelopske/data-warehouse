-- source: GIB.tq_gis.pol_test  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_batch_no') AS pol_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_status') AS new_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'old_status') AS old_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pol_test'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
