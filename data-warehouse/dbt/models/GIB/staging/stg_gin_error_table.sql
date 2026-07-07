-- source: GIB.tq_gis.gin_error_table  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'descr')    AS descr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error')    AS error,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_error_table'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
