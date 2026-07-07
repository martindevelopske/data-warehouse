-- source: CRM.tq_crm.tmp_sys_rpt_parameters  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_code') AS rptp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_rpt_code') AS rptp_rpt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_name') AS rptp_param_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_desc') AS rptp_param_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_prompt') AS rptp_param_prompt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_type') AS rptp_param_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_parent_code') AS rptp_parent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_query') AS rptp_query,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_clause') AS rptp_param_clause,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_user_required') AS rptp_user_required,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rptp_child_code') AS rptp_child_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rptp_param_active') AS rptp_param_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tmp_sys_rpt_parameters'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
