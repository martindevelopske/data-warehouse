-- source: CRM.tq_crm.tqc_clnt_logged_errors  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'log_id')    AS log_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'log_desc') AS log_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'log_cnl_pin') AS log_cnl_pin,
  JSONExtractString(if(op = 'd', before_data, after_data), 'log_cln_reg') AS log_cln_reg,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'log_cln_code') AS log_cln_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'log_status') AS log_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_clnt_logged_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
