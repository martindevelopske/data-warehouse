-- source: COP.tq_crm.tqc_email_msgs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_code')) AS email_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_sys_code')) AS email_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_sys_module')) AS email_sys_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_clnt_code')) AS email_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_agn_code')) AS email_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_POL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_pol_code')) AS email_pol_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_pol_no')) AS email_pol_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_clm_no')) AS email_clm_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_address')) AS email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_msg')) AS email_msg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_status')) AS email_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_prepared_by')) AS email_prepared_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_prepared_date')) AS email_prepared_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_send_date')) AS email_send_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_quot_code')) AS email_quot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_QUOT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_quot_no')) AS email_quot_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_usr_code')) AS email_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SENT_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SENT_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_sent_response')) AS email_sent_response,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SUBJ'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SUBJ'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_subj')) AS email_subj,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_TEL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_tel_no')) AS email_tel_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_email_msgs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
