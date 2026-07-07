-- source: CRM.tq_crm.tqc_client_complaints  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comp_code') AS comp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'comp_clnt_code') AS comp_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comp_subject') AS comp_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'comp_message') AS comp_message,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_complaints'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
