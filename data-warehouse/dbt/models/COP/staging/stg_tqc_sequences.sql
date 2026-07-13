-- source: COP.tq_crm.tqc_sequences  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_code')) AS tseq_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_type')) AS tseq_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_NO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_NO_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_no_type')) AS tseq_no_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_BRN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEQ_BRN'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_brn')) AS tseq_brn,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_UWYR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEQ_UWYR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_uwyr')) AS tseq_uwyr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_NEXT_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEQ_NEXT_NO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_next_no')) AS tseq_next_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_clnt_type')) AS tseq_clnt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSEQ_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tseq_org_code')) AS tseq_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_modified_by')) AS tseq_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_modified_date')) AS tseq_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_created_date')) AS tseq_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSEQ_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSEQ_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tseq_created_by')) AS tseq_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sequences'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
