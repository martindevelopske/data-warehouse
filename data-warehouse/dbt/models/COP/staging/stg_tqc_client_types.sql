-- source: COP.tq_crm.tqc_client_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnty_code')) AS clnty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_clnt_type')) AS clnty_clnt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_category')) AS clnty_category,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_type')) AS clnty_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_PERSON'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_person')) AS clnty_person,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_desc')) AS clnty_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_CLNT_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_CLNT_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_clnt_default')) AS clnty_clnt_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_created_by')) AS clnty_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_created_date')) AS clnty_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_modified_by')) AS clnty_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTY_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'clnty_modified_date')) AS clnty_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTY_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTY_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnty_org_code')) AS clnty_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
