-- source: CRM.tq_crm.tqc_user_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_code') AS usrl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_field') AS usrl_field,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_old_value') AS usrl_old_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_new_value') AS usrl_new_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_action') AS usrl_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_date') AS usrl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_usr_code') AS usrl_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_posted_by') AS usrl_posted_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usrl_no')   AS usrl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_remote_addr') AS usrl_remote_addr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usrl_browser') AS usrl_browser,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
