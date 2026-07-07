-- source: CRM.tq_crm.tqc_agent_logs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code') AS agnl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_field') AS agnl_field,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_old_value') AS agnl_old_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_new_value') AS agnl_new_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_action') AS agnl_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_date') AS agnl_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_agn_code') AS agnl_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_posted_by') AS agnl_posted_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_no')   AS agnl_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_browser') AS agnl_browser,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_remote_addr') AS agnl_remote_addr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agent_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
