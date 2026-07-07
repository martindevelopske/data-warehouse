-- source: GIB.tq_gis.ps_txn  topic: GIB_tq_gis_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')        AS id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'parentid')  AS parentid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'collid')    AS collid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'content')  AS content,
  JSONExtractString(if(op = 'd', before_data, after_data), 'creation_date') AS creation_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_medium
WHERE source_table = 'ps_txn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
