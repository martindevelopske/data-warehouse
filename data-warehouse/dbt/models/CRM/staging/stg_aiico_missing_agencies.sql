-- source: CRM.tq_crm.aiico_missing_agencies  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_code') AS agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_unit_code') AS agent_unit_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agency_code') AS agency_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'joining_date') AS joining_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agent_name') AS agent_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'aiico_missing_agencies'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
