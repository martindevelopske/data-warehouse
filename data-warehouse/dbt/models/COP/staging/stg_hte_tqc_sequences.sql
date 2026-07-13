-- source: COP.tq_crm.hte_tqc_sequences  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'created_date')) AS created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_date')) AS modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_code')) AS tseq_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'created_by')) AS created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'modified_by')) AS modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_BRN'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_BRN'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_brn')) AS tseq_brn,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_clnt_type')) AS tseq_clnt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_NEXT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_NEXT_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_next_no')) AS tseq_next_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_NO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_NO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_no_type')) AS tseq_no_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_ORG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_ORG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_org_code')) AS tseq_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_type')) AS tseq_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_UWYR'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_UWYR'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_uwyr')) AS tseq_uwyr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
