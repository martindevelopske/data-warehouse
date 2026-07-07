-- source: CRM.tq_crm.tqc_required_documents_assignments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoca_code') AS rdoca_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoca_account_sub_type') AS rdoca_account_sub_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoca_account_sub_type_code') AS rdoca_account_sub_type_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoca_account_type') AS rdoca_account_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rdoca_mandatory') AS rdoca_mandatory,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoca_rdoc_code') AS rdoca_rdoc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_required_documents_assignments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
