-- source: CRM.tq_crm.tqc_security_questions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'secq_code') AS secq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'secq_sht_desc') AS secq_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'secq_desc') AS secq_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_security_questions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
