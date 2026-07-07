-- source: CRM.tq_crm.agent_teams  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code') AS agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'team_code') AS team_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'agent_teams'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
