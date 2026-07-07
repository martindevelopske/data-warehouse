-- source: CRM.tq_crm.tqc_dms_doc_metadata  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_code')  AS ddm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ddm_sdt_code') AS ddm_sdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_name') AS ddm_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_desc') AS ddm_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ddm_mapped') AS ddm_mapped,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_dms_doc_metadata'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
