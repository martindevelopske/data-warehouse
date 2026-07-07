-- source: CRM.tq_crm.tqc_statuses  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'status_id') AS status_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_code') AS status_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'status_desc') AS status_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_statuses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
