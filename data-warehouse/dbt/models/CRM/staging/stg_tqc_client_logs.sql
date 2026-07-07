-- source: CRM.tq_crm.tqc_client_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntl_code') AS clntl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_field') AS clntl_field,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_old_value') AS clntl_old_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_new_value') AS clntl_new_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_action') AS clntl_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_date') AS clntl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntl_clnt_code') AS clntl_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_posted_by') AS clntl_posted_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntl_no')  AS clntl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_browser') AS clntl_browser,
  JSONExtractString(if(op = 'd', before_data, after_data), 'clntl_remote_addr') AS clntl_remote_addr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
