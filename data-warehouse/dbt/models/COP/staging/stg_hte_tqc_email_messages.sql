-- source: COP.tq_crm.hte_tqc_email_messages  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_agn_code')) AS email_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_clnt_code')) AS email_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_code')) AS email_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_prepared_date')) AS email_prepared_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SEND_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_send_date')) AS email_send_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMAIL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'email_sys_code')) AS email_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_address')) AS email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_AGGREGATOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_AGGREGATOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_aggregator')) AS email_aggregator,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_ATTACHMENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_ATTACHMENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_attachment_name')) AS email_attachment_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_BCC_ADDRESSES'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_BCC_ADDRESSES'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_bcc_addresses')) AS email_bcc_addresses,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_CC_ADDRESSES'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_CC_ADDRESSES'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_cc_addresses')) AS email_cc_addresses,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_CLM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_clm_no')) AS email_clm_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_MSG'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_msg')) AS email_msg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_POL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_POL_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_pol_code')) AS email_pol_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_POL_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_pol_no')) AS email_pol_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_PREPARED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_prepared_by')) AS email_prepared_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_QUOT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_QUOT_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_quot_code')) AS email_quot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SENDER_ADDRES'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SENDER_ADDRES'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_sender_addres')) AS email_sender_addres,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SENT_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SENT_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_sent_response')) AS email_sent_response,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_status')) AS email_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SUBJ'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SUBJ'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_subj')) AS email_subj,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_sys_module')) AS email_sys_module,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_email_messages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
