-- source: COP.tq_crm.hte_gin_documents_reqrd  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_CLP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_CLP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_clp_code')) AS docr_clp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_id')) AS docr_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_MANDTRY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_MANDTRY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_mandtry')) AS docr_mandtry,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_CERT_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_CERT_DOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_cert_doc')) AS docr_cert_doc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_level')) AS docr_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_gin_documents_reqrd'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
