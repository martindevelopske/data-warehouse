-- source: CRM.tq_crm.aiico_load_agents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code') AS agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_unit_code') AS agent_unit_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency_code') AS agency_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'joining_date') AS joining_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name') AS agent_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_address') AS agent_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'telephone') AS telephone,
  JSONExtractString(if(op = 'd', before_data, after_data), 'fax')      AS fax,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gender')   AS gender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'license')  AS license,
  JSONExtractString(if(op = 'd', before_data, after_data), 'terminated') AS terminated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'terminated_date') AS terminated_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_status') AS agent_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ported')   AS ported,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ported_err_msg') AS ported_err_msg,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'aiico_load_agents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
