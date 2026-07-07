-- source: CRM.tq_crm.tqc_labels  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'label_code') AS label_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'label_name') AS label_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'label_value') AS label_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'label_status') AS label_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'label_desc') AS label_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_labels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
