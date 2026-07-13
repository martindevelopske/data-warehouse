-- source: COP.tq_crm.tqc_company_memo_cc  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cc_code')) AS cc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_COMEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CC_COMEM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cc_comem_code')) AS cc_comem_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cc_name')) AS cc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CC_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cc_address')) AS cc_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CC_REMARKS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cc_remarks')) AS cc_remarks,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cc_type')) AS cc_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_CODETOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'CC_CODETOWN'), JSONExtractString(if(op = 'd', before_data, after_data), 'cc_codetown')) AS cc_codetown,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_EMAIL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CC_EMAIL_ADDR'), JSONExtractString(if(op = 'd', before_data, after_data), 'cc_email_addr')) AS cc_email_addr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_ADDRESSEE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CC_ADDRESSEE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cc_addressee_code')) AS cc_addressee_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CC_ADDRESSEE_TYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CC_ADDRESSEE_TYPE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cc_addressee_type')) AS cc_addressee_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_company_memo_cc'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
