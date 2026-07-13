-- source: COP.tq_crm.hte_tqc_msg_templates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_code')) AS msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MSGT_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_prod_code')) AS msgt_prod_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MSGT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_sys_code')) AS msgt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_TSS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MSGT_TSS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'msgt_tss_code')) AS msgt_tss_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSG_THEME_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSG_THEME_COLOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'msg_theme_color')) AS msg_theme_color,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_active')) AS msgt_active,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_APPL_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_APPL_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_appl_level')) AS msgt_appl_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_default')) AS msgt_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_email_address')) AS msgt_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_EMBEDDED_IMAGE_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_EMBEDDED_IMAGE_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_embedded_image_url')) AS msgt_embedded_image_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_HTML_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_HTML_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_html_msg')) AS msgt_html_msg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_IS_HTML'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_IS_HTML'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_is_html')) AS msgt_is_html,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg')) AS msgt_msg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_MSG_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_MSG_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg_subject')) AS msgt_msg_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_RECIPIENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_RECIPIENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_recipient')) AS msgt_recipient,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_RECIPIENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_RECIPIENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_recipient_name')) AS msgt_recipient_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_SENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_SENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sender')) AS msgt_sender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sht_desc')) AS msgt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_module')) AS msgt_sys_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_SYS_PROD'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_SYS_PROD'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_prod')) AS msgt_sys_prod,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_SYS_PROD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_SYS_PROD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_sys_prod_name')) AS msgt_sys_prod_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_TEMP_PURPOSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_TEMP_PURPOSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_temp_purpose')) AS msgt_temp_purpose,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_type')) AS msgt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_IMAGE_BODY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_IMAGE_BODY'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_image_body')) AS msgt_image_body,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MSGT_MSG_HTML'), JSONExtractString(if(op = 'd', before_data, after_data), 'MSGT_MSG_HTML'), JSONExtractString(if(op = 'd', before_data, after_data), 'msgt_msg_html')) AS msgt_msg_html,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_msg_templates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
