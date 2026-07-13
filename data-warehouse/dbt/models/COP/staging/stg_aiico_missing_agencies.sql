-- source: COP.tq_crm.aiico_missing_agencies  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code')) AS agent_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_UNIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_UNIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_unit_code')) AS agent_unit_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENCY_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENCY_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agency_code')) AS agency_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'joining_date')) AS joining_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name')) AS agent_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'aiico_missing_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
