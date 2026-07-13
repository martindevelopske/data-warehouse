-- source: COP.tq_crm.agent_teams  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code')) AS agent_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TEAM_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TEAM_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'team_code')) AS team_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'agent_teams'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
