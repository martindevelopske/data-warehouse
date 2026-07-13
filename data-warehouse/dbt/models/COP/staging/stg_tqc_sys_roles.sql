-- source: COP.tq_crm.tqc_sys_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srls_code')) AS srls_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRLS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srls_sys_code')) AS srls_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_name')) AS srls_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_CRT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_CRT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_crt_date')) AS srls_crt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_sht_desc')) AS srls_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_status')) AS srls_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_created_by')) AS srls_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_AUTHORIZED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_authorized_by')) AS srls_authorized_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_AUTHORIZED'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_authorized')) AS srls_authorized,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_visible')) AS srls_visible,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRLS_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srls_org_code')) AS srls_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_EDITED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_EDITED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_edited_by')) AS srls_edited_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_created_date')) AS srls_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_modified_date')) AS srls_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRLS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRLS_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'srls_modified_by')) AS srls_modified_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
