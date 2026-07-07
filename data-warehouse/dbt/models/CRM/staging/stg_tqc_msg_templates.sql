-- source: CRM.tq_crm.tqc_msg_templates  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_code') AS msgt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sht_desc') AS msgt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg') AS msgt_msg,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_sys_code') AS msgt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_module') AS msgt_sys_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_type') AS msgt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_default') AS msgt_default,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_prod_code') AS msgt_prod_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_created_by') AS msgt_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_updated_by') AS msgt_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg_subject') AS msgt_msg_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_prod_name') AS msgt_sys_prod_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_prod') AS msgt_sys_prod,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_html_msg') AS msgt_html_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_is_html') AS msgt_is_html,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msg_recipient') AS msg_recipient,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msg_theme_color') AS msg_theme_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sender') AS msgt_sender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_not_code') AS msgt_not_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_active') AS msgt_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_msg_templates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
