-- source: COP.tq_crm.tqc_service_request_documents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SERV_DOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_doc_code')) AS serv_doc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_file_name')) AS serv_doc_file_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_MIME_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_MIME_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_mime_type')) AS serv_doc_mime_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_desc')) AS serv_doc_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_id')) AS serv_doc_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_name')) AS serv_doc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_POSTED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_posted_by')) AS serv_posted_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_POSTED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_POSTED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_posted_on')) AS serv_posted_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_ref_no')) AS serv_doc_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_remarks')) AS serv_doc_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SERV_DOC_TSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_doc_tsr_code')) AS serv_doc_tsr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_SRD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SERV_DOC_SRD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'serv_doc_srd_code')) AS serv_doc_srd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SERV_DOC_SRD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SERV_DOC_SRD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'serv_doc_srd_desc')) AS serv_doc_srd_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_service_request_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
