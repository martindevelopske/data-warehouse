-- source: COP.tq_crm.tqc_required_documents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_code')) AS rdoc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_sht_desc')) AS rdoc_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'roc_desc')) AS roc_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROC_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROC_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'roc_mandatory')) AS roc_mandatory,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROC_DATE_ADDED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROC_DATE_ADDED'), JSONExtractString(if(op = 'd', before_data, after_data), 'roc_date_added')) AS roc_date_added,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROC_EXEMPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROC_EXEMPTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'roc_exempted')) AS roc_exempted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ROC_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ROC_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'roc_account_type')) AS roc_account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDOC_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_org_code')) AS rdoc_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_required_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
