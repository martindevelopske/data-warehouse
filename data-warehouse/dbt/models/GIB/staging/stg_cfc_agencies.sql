-- source: GIB.tq_gis.cfc_agencies  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agencyno') AS agencyno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agencyname') AS agencyname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agencyhead') AS agencyhead,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agentno')   AS agentno,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_nos') AS agent_nos,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
