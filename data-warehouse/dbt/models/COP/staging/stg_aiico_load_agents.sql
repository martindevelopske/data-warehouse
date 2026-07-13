-- source: COP.tq_crm.aiico_load_agents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code')) AS agent_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_UNIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_UNIT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_unit_code')) AS agent_unit_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENCY_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENCY_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agency_code')) AS agency_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOINING_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'joining_date')) AS joining_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name')) AS agent_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_address')) AS agent_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TELEPHONE'), JSONExtractString(if(op = 'd', before_data, after_data), 'telephone')) AS telephone,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAX'), JSONExtractString(if(op = 'd', before_data, after_data), 'fax')) AS fax,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'gender')) AS gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LICENSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LICENSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'license')) AS license,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TERMINATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'TERMINATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'terminated')) AS terminated,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TERMINATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TERMINATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'terminated_date')) AS terminated_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGENT_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agent_status')) AS agent_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'PORTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ported')) AS ported,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PORTED_ERR_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'PORTED_ERR_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'ported_err_msg')) AS ported_err_msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'aiico_load_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
