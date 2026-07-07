-- source: GIB.tq_gis.pa_inflat_errors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'batch_no')  AS batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'v_error')  AS v_error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'pa_inflat_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
