-- source: COP.tq_crm.hte_tqc_client_titles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_code')) AS clt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clt_created_date')) AS clt_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clt_modified_date')) AS clt_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLT_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clt_org_code')) AS clt_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnt_desc')) AS clnt_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clt_created_by')) AS clt_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLT_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'clt_gender')) AS clt_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clt_modified_by')) AS clt_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'clt_sht_desc')) AS clt_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_client_titles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
