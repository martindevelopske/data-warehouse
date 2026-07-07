-- source: GIB.tq_gis.eric_clients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'client_id') AS client_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'client_name') AS client_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gis_agent_id') AS gis_agent_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_agent_sht') AS gis_agent_sht,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gis_agent_name') AS gis_agent_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'eric_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
