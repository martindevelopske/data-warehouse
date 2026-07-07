-- source: CRM.tq_crm.tqc_serv_req_comments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'src_code')  AS src_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'src_tsr_code') AS src_tsr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'src_client_comment') AS src_client_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'src_solution') AS src_solution,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_serv_req_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
