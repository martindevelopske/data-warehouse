-- source: CRM.tq_crm.tqc_parameters  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_code') AS param_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_name') AS param_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_value') AS param_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_status') AS param_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_desc') AS param_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_agent_pwd') AS mail_agent_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_created_by') AS param_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_created_date') AS param_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_modified_by') AS param_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_modified_date') AS param_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'param_error_message') AS param_error_message,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'param_org_code') AS param_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_parameters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
