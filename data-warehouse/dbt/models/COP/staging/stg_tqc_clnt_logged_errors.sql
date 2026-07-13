-- source: COP.tq_crm.tqc_clnt_logged_errors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LOG_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'log_id')) AS log_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOG_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'log_desc')) AS log_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_CNL_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOG_CNL_PIN'), JSONExtractString(if(op = 'd', before_data, after_data), 'log_cnl_pin')) AS log_cnl_pin,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_CLN_REG'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOG_CLN_REG'), JSONExtractString(if(op = 'd', before_data, after_data), 'log_cln_reg')) AS log_cln_reg,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_CLN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LOG_CLN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'log_cln_code')) AS log_cln_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOG_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'log_status')) AS log_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_clnt_logged_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
