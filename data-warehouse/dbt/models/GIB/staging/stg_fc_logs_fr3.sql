-- source: GIB.tq_gis.fc_logs_fr3  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no_old') AS mtran_no_old,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no_new') AS mtran_no_new,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'fc_logs_fr3'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
