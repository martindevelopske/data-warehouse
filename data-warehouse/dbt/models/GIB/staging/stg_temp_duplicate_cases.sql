-- source: GIB.tq_gis.temp_duplicate_cases  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_name') AS case_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'count')     AS count,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'temp_duplicate_cases'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
