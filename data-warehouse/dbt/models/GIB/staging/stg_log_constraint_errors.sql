-- source: GIB.tq_gis.log_constraint_errors  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'constraint_name') AS constraint_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'constraint_type') AS constraint_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'table_name') AS table_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'r_constraint_name') AS r_constraint_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'r_owner')  AS r_owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errorlogged') AS errorlogged,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status')   AS status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'log_constraint_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
