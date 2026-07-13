-- source: COP.tq_crm.tqc_sp_documents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SDOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdocr_code')) AS sdocr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SDOCR_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdocr_rdoc_code')) AS sdocr_rdoc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SDOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdocr_clnt_code')) AS sdocr_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_submited')) AS sdocr_submited,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_date_s')) AS sdocr_date_s,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_ref_no')) AS sdocr_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_rmrk')) AS sdocr_rmrk,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_user_receivd')) AS sdocr_user_receivd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDOCR_DOCID'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDOCR_DOCID'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdocr_docid')) AS sdocr_docid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sp_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
