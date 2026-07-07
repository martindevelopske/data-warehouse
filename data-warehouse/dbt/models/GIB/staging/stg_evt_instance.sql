-- source: GIB.tq_gis.evt_instance  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'profile_id') AS profile_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'event_id')  AS event_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'node_name') AS node_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'destination_name') AS destination_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'daemon_id') AS daemon_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agent_id')  AS agent_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'status')    AS status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'error_code') AS error_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error_text') AS error_text,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_instance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
