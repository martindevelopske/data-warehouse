-- source: CRM.tq_crm.tqc_memos  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memo_code') AS memo_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'memo_subject') AS memo_subject,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'memo_mtyp_code') AS memo_mtyp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_memos'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
