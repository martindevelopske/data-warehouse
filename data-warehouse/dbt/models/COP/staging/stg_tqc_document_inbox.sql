-- source: COP.tq_crm.tqc_document_inbox  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBOX_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBOX_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbox_id')) AS dbox_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBOX_DOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'DBOX_DOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_name')) AS dbox_doc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBOX_DOC_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DBOX_DOC_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_url')) AS dbox_doc_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBOX_DOC_AUTHOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'DBOX_DOC_AUTHOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_author')) AS dbox_doc_author,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBOX_DOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DBOX_DOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_desc')) AS dbox_doc_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_document_inbox'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
