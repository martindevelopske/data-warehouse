-- source: COP.tq_crm.tqc_custom_alert  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_date')) AS tca_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_name')) AS tca_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_sht_desc')) AS tca_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCA_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_sys_code')) AS tca_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_email')) AS tca_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_SMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_SMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_sms')) AS tca_sms,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_EMAIL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCA_EMAIL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_email_msgt_code')) AS tca_email_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_SMS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCA_SMS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_sms_msgt_code')) AS tca_sms_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_CHECK_ALERT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCA_CHECK_ALERT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tca_check_alert')) AS tca_check_alert,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCA_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_msgt_code')) AS tca_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCA_ALRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCA_ALRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tca_alrt_code')) AS tca_alrt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_custom_alert'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
