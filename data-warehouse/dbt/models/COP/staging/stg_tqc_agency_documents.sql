-- source: COP.tq_crm.tqc_agency_documents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADOCR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adocr_code')) AS adocr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADOCR_RDOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adocr_rdoc_code')) AS adocr_rdoc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ADOCR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'adocr_agn_code')) AS adocr_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADOCR_SUBMITED'), JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_submited')) AS adocr_submited,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADOCR_DATE_S'), JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_date_s')) AS adocr_date_s,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADOCR_REF_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_ref_no')) AS adocr_ref_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADOCR_RMRK'), JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_rmrk')) AS adocr_rmrk,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADOCR_USER_RECEIVD'), JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_user_receivd')) AS adocr_user_receivd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ADOCR_DOCID'), JSONExtractString(if(op = 'd', before_data, after_data), 'ADOCR_DOCID'), JSONExtractString(if(op = 'd', before_data, after_data), 'adocr_docid')) AS adocr_docid,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
