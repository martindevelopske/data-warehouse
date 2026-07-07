-- source: CRM.tq_crm.tqc_sys_doc_types  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdt_code')  AS sdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_name') AS sdt_content_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_desc') AS sdt_content_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_type') AS sdt_content_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_type_mapping') AS sdt_type_mapping,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_mapping') AS sdt_content_mapping,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sys_doc_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
