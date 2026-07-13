-- source: COP.tq_crm.tqc_required_documents_assignments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDOCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoca_code')) AS rdoca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOCA_ACCOUNT_SUB_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOCA_ACCOUNT_SUB_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoca_account_sub_type')) AS rdoca_account_sub_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOCA_ACCOUNT_SUB_TYPE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDOCA_ACCOUNT_SUB_TYPE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoca_account_sub_type_code')) AS rdoca_account_sub_type_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOCA_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOCA_ACCOUNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoca_account_type')) AS rdoca_account_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOCA_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOCA_MANDATORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoca_mandatory')) AS rdoca_mandatory,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOCA_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDOCA_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoca_rdoc_code')) AS rdoca_rdoc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_required_documents_assignments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
