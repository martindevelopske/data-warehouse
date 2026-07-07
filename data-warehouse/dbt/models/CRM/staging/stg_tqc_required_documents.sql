-- source: CRM.tq_crm.tqc_required_documents  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_code') AS rdoc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_sht_desc') AS rdoc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_desc') AS roc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_mandatory') AS roc_mandatory,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_date_added') AS roc_date_added,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_exempted') AS roc_exempted,
  JSONExtractString(if(op = 'd', before_data, after_data), 'roc_account_type') AS roc_account_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_org_code') AS rdoc_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_required_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
