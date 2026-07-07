-- source: CRM.tq_crm.tqc_email_statement_logs  topic: CRM_tq_crm_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_code') AS eml_stmt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_email_to') AS eml_stmt_email_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_subject') AS eml_stmt_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_rpt_name') AS eml_stmt_rpt_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_email_from') AS eml_stmt_email_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_message') AS eml_stmt_message,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_client_code') AS eml_stmt_client_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_agn_code') AS eml_stmt_agn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'eml_stmt_type') AS eml_stmt_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_send_dt') AS eml_stmt_send_dt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_sent_by') AS eml_stmt_sent_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_policy_no') AS eml_stmt_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_cmb_claim_no') AS eml_stmt_cmb_claim_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eml_stmt_memo_type') AS eml_stmt_memo_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_high
WHERE source_table = 'tqc_email_statement_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
