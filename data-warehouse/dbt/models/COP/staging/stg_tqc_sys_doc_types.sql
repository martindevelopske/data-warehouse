-- source: COP.tq_crm.tqc_sys_doc_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdt_code')) AS sdt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDT_CONTENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDT_CONTENT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_name')) AS sdt_content_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDT_CONTENT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDT_CONTENT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_desc')) AS sdt_content_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDT_CONTENT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDT_CONTENT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_type')) AS sdt_content_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDT_TYPE_MAPPING'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDT_TYPE_MAPPING'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_type_mapping')) AS sdt_type_mapping,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDT_CONTENT_MAPPING'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDT_CONTENT_MAPPING'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_content_mapping')) AS sdt_content_mapping,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_doc_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
