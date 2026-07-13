-- source: COP.tq_crm.tqc_sms_messages_backup2023  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_code')) AS sms_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_sys_code')) AS sms_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sys_module')) AS sms_sys_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_clnt_code')) AS sms_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_agn_code')) AS sms_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_pol_code')) AS sms_pol_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_pol_no')) AS sms_pol_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_clm_no')) AS sms_clm_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_tel_no')) AS sms_tel_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_msg')) AS sms_msg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_status')) AS sms_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_prepared_by')) AS sms_prepared_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_PREPARED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_PREPARED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_prepared_date')) AS sms_prepared_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_send_date')) AS sms_send_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_quot_code')) AS sms_quot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_quot_no')) AS sms_quot_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_usr_code')) AS sms_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SENT_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SENT_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sent_response')) AS sms_sent_response,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_type')) AS sms_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_PRP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_prp_code')) AS sms_prp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sms_messages_backup2023'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
