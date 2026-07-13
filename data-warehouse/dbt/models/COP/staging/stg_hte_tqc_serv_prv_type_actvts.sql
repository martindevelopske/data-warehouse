-- source: COP.tq_crm.hte_tqc_serv_prv_type_actvts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPTA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_code')) AS spta_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_EMAIL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPTA_EMAIL_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_email_msgt_code')) AS spta_email_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_REPORT_DAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPTA_REPORT_DAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_report_days')) AS spta_report_days,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_SMS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPTA_SMS_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_sms_msgt_code')) AS spta_sms_msgt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPTA_SPT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spta_spt_code')) AS spta_spt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPTA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spta_desc')) AS spta_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_SEND_EMAIL_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPTA_SEND_EMAIL_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'spta_send_email_default')) AS spta_send_email_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_SEND_MSG_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPTA_SEND_MSG_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'spta_send_msg_default')) AS spta_send_msg_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPTA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPTA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spta_sht_desc')) AS spta_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_serv_prv_type_actvts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
