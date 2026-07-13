-- source: COP.tq_crm.tqc_documents_register  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_id')) AS docr_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_name')) AS docr_doc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DOC_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DOC_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_url')) AS docr_doc_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DOC_AUTHOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DOC_AUTHOR'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_author')) AS docr_doc_author,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DOC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_doc_desc')) AS docr_doc_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_clnt_code')) AS docr_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_POL_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_POL_POLICY_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_pol_policy_no')) AS docr_pol_policy_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_CLAIM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_CLAIM_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_claim_no')) AS docr_claim_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_QUOT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_quot_code')) AS docr_quot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_level')) AS docr_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_sys_code')) AS docr_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_POL_BATCH_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_POL_BATCH_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_pol_batch_no')) AS docr_pol_batch_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_date_created')) AS docr_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DOCR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'docr_agn_code')) AS docr_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DISPATCHED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DISPATCHED'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_dispatched')) AS docr_dispatched,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DISPATCH_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DISPATCH_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_dispatch_dt')) AS docr_dispatch_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DOCR_DISPATCHABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DOCR_DISPATCHABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'docr_dispatchable')) AS docr_dispatchable,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_documents_register'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
