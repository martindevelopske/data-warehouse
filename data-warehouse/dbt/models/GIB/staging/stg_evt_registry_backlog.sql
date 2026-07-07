-- source: GIB.tq_gis.evt_registry_backlog  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'appid')    AS appid,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event_name') AS event_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'system_name') AS system_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'node_name') AS node_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occur_date') AS occur_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'severity')  AS severity,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'chunk_seq_number') AS chunk_seq_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'message')  AS message,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_registry_backlog'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
