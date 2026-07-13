-- source: COP.tq_crm.gin_reqrd_documents  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDOC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_id')) AS rdoc_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_sht_desc')) AS rdoc_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_desc')) AS rdoc_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_MANDTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_MANDTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_mandtry')) AS rdoc_mandtry,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_NB_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_NB_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_nb_doc')) AS rdoc_nb_doc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_EN_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_EN_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_en_doc')) AS rdoc_en_doc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_RN_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_RN_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_rn_doc')) AS rdoc_rn_doc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_CERT_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_CERT_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_cert_doc')) AS rdoc_cert_doc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_CLM_LOP_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_CLM_LOP_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_clm_lop_doc')) AS rdoc_clm_lop_doc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_CLM_PAY_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_CLM_PAY_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_clm_pay_doc')) AS rdoc_clm_pay_doc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_VALID_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RDOC_VALID_PRD'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rdoc_valid_prd')) AS rdoc_valid_prd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_VALID_PRD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_VALID_PRD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_valid_prd_type')) AS rdoc_valid_prd_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_DATE_SUBMITTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_DATE_SUBMITTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_date_submitted')) AS rdoc_date_submitted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RDOC_DATE_RECEIVED'), JSONExtractString(if(op = 'd', before_data, after_data), 'RDOC_DATE_RECEIVED'), JSONExtractString(if(op = 'd', before_data, after_data), 'rdoc_date_received')) AS rdoc_date_received,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'gin_reqrd_documents'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
