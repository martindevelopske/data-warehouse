-- source: COP.tq_crm.tqc_alert_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_code')) AS alrt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_type')) AS alrt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_sys_code')) AS alrt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_email')) AS alrt_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_SMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRT_SMS'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_sms')) AS alrt_sms,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_SCREEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRT_SCREEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_screen')) AS alrt_screen,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_EMAIL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRT_EMAIL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_email_msgt_code')) AS alrt_email_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_SMS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRT_SMS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_sms_msgt_code')) AS alrt_sms_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_GRP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRT_GRP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_grp_usr_code')) AS alrt_grp_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_NORM_AUTO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRT_NORM_AUTO'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_norm_auto')) AS alrt_norm_auto,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_CHECK_ALERT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRT_CHECK_ALERT'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_check_alert')) AS alrt_check_alert,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ALRT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'alrt_sht_desc')) AS alrt_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ALRT_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ALRT_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'alrt_msgt_code')) AS alrt_msgt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_alert_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
