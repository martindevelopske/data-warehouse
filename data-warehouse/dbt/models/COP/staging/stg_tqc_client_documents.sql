-- source: COP.tq_crm.tqc_client_documents  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CDOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_code')) AS cdocr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CDOCR_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_rdoc_code')) AS cdocr_rdoc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CDOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_clnt_code')) AS cdocr_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CDOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_submited')) AS cdocr_submited,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'CDOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_date_s')) AS cdocr_date_s,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'CDOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_ref_no')) AS cdocr_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'CDOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_rmrk')) AS cdocr_rmrk,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CDOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'cdocr_user_receivd')) AS cdocr_user_receivd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOCR_DOCID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CDOCR_DOCID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cdocr_docid')) AS cdocr_docid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CDOC_DOCID'), JSONExtractString(if(op = 'd', before_data, after_data), 'CDOC_DOCID'), JSONExtractString(if(op = 'd', before_data, after_data), 'cdoc_docid')) AS cdoc_docid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'tqc_client_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
