-- source: GIB.tq_gis.evt_history  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'node_name') AS node_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agent_id')  AS agent_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'severity')  AS severity,
  JSONExtractString(if(op = 'd', before_data, after_data), 'object_name') AS object_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'occur_date') AS occur_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event_name') AS event_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'message')  AS message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ack_date') AS ack_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ack_by')    AS ack_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ack_comments') AS ack_comments,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'notify_id') AS notify_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_history'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
