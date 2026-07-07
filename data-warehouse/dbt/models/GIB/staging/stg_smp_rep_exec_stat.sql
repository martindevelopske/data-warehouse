-- source: GIB.tq_gis.smp_rep_exec_stat  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'status')    AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'product')  AS product,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error_text') AS error_text,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'smp_rep_exec_stat'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
