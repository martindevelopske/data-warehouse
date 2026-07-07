-- source: CRM.tq_crm.tqc_memo_header  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memh_code') AS memh_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memh_comem_code') AS memh_comem_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memh_memo_code') AS memh_memo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'memh_memo_subject') AS memh_memo_subject,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_memo_header'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
