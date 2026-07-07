-- source: GIB.tq_gis.cfc_agt_relation  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent')    AS agent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name') AS agent_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_rel1_type') AS agent_rel1_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_rel1_agent') AS agent_rel1_agent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_rel21_type') AS agent_rel21_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_rel2_agent') AS agent_rel2_agent,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cummcom')   AS cummcom,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agtdotted') AS agtdotted,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'cfc_agt_relation'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
