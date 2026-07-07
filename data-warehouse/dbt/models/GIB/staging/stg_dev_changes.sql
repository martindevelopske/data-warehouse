-- source: GIB.tq_gis.dev_changes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddl_date') AS ddl_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner')    AS owner,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type')     AS type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name')     AS name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sysevent') AS sysevent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sql_txt')  AS sql_txt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'change_saved') AS change_saved,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'dev_changes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
