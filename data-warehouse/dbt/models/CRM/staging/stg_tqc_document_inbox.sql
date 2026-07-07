-- source: CRM.tq_crm.tqc_document_inbox  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbox_id')   AS dbox_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_name') AS dbox_doc_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_url') AS dbox_doc_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_author') AS dbox_doc_author,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dbox_doc_desc') AS dbox_doc_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_document_inbox'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
