-- source: GIB.tq_gis.toad_plan_sql  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'username') AS username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'statement_id') AS statement_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp') AS timestamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'statement') AS statement,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'toad_plan_sql'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
