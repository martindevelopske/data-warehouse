-- source: GIB.tq_gis.qd_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'context')  AS context,
  JSONExtractString(if(op = 'd', before_data, after_data), 'text')     AS text,
  JSONExtractString(if(op = 'd', before_data, after_data), 'call_stack') AS call_stack,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_on') AS created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_by') AS created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_on') AS changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'changed_by') AS changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'qd_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
