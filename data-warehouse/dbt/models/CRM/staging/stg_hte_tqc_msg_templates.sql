-- source: CRM.tq_crm.hte_tqc_msg_templates  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_code') AS msgt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_prod_code') AS msgt_prod_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_sys_code') AS msgt_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_tss_code') AS msgt_tss_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msg_theme_color') AS msg_theme_color,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_active') AS msgt_active,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_appl_level') AS msgt_appl_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_default') AS msgt_default,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_email_address') AS msgt_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_embedded_image_url') AS msgt_embedded_image_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_html_msg') AS msgt_html_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_is_html') AS msgt_is_html,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg') AS msgt_msg,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg_subject') AS msgt_msg_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_recipient') AS msgt_recipient,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_recipient_name') AS msgt_recipient_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sender') AS msgt_sender,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sht_desc') AS msgt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_module') AS msgt_sys_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_prod') AS msgt_sys_prod,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_prod_name') AS msgt_sys_prod_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_temp_purpose') AS msgt_temp_purpose,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_type') AS msgt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_image_body') AS msgt_image_body,
  JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg_html') AS msgt_msg_html,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_msg_templates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
