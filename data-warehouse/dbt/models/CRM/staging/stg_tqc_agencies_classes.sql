-- source: CRM.tq_crm.tqc_agencies_classes  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnc_class_code') AS agnc_class_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'agnc_class_desc') AS agnc_class_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_agencies_classes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
