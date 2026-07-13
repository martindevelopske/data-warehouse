-- source: COP.tq_crm.tqc_agencies_emails  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnl_code')) AS agnl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_no')) AS agnl_agn_acc_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_account_type')) AS agnl_account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_ACC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_acc_name')) AS agnl_agn_acc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address')) AS agnl_agn_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS1'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address1')) AS agnl_agn_email_address1,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS2'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address2')) AS agnl_agn_email_address2,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS3'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS3'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address3')) AS agnl_agn_email_address3,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS4'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS4'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address4')) AS agnl_agn_email_address4,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS5'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS5'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address5')) AS agnl_agn_email_address5,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS6'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS6'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address6')) AS agnl_agn_email_address6,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS7'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS7'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address7')) AS agnl_agn_email_address7,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS8'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS8'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address8')) AS agnl_agn_email_address8,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS9'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS9'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address9')) AS agnl_agn_email_address9,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS10'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS10'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address10')) AS agnl_agn_email_address10,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS11'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNL_AGN_EMAIL_ADDRESS11'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnl_agn_email_address11')) AS agnl_agn_email_address11,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agencies_emails'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
