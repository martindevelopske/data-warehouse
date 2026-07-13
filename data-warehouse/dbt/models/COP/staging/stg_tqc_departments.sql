-- source: COP.tq_crm.tqc_departments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dep_code')) AS dep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_sht_desc')) AS dep_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_name')) AS dep_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_wef')) AS dep_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_wet')) AS dep_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_created_by')) AS dep_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_created_date')) AS dep_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_modified_by')) AS dep_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEP_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dep_modified_date')) AS dep_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEP_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dep_org_code')) AS dep_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEP_SUPERVISOR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEP_SUPERVISOR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dep_supervisor_code')) AS dep_supervisor_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_departments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
