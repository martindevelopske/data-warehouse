-- source: CRM.tq_crm.tqc_service_provider_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprl_code') AS sprl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_field') AS sprl_field,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_old_value') AS sprl_old_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_new_value') AS sprl_new_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_action') AS sprl_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_date') AS sprl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprl_spr_code') AS sprl_spr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_posted_by') AS sprl_posted_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprl_no')   AS sprl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_browser') AS sprl_browser,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sprl_remote_addr') AS sprl_remote_addr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_service_provider_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
