-- source: GIB.tq_gis.tex_insurer_agents  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ia_code')   AS ia_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ia_date_created') AS ia_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ia_end_date') AS ia_end_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ia_agent_id') AS ia_agent_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ia_insurer_id') AS ia_insurer_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'tex_insurer_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
