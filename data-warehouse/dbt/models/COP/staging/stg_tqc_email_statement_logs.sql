-- source: COP.tq_crm.tqc_email_statement_logs  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EML_STMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_code')) AS eml_stmt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_EMAIL_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_EMAIL_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_email_to')) AS eml_stmt_email_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_subject')) AS eml_stmt_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_RPT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_rpt_name')) AS eml_stmt_rpt_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_EMAIL_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_EMAIL_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_email_from')) AS eml_stmt_email_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_MESSAGE'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_message')) AS eml_stmt_message,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_CLIENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EML_STMT_CLIENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_client_code')) AS eml_stmt_client_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EML_STMT_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_agn_code')) AS eml_stmt_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_TYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EML_STMT_TYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_type')) AS eml_stmt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_SEND_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_SEND_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_send_dt')) AS eml_stmt_send_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_SENT_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_SENT_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_sent_by')) AS eml_stmt_sent_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_policy_no')) AS eml_stmt_policy_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_CMB_CLAIM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_CMB_CLAIM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_cmb_claim_no')) AS eml_stmt_cmb_claim_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EML_STMT_MEMO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EML_STMT_MEMO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_memo_type')) AS eml_stmt_memo_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'tqc_email_statement_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
