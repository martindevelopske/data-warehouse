-- source: COP.tq_crm.hte_tqc_mode_of_identity  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MOI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'moi_code')) AS moi_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOI_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'moi_created_date')) AS moi_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOI_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'moi_modified_date')) AS moi_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MOI_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'moi_org_code')) AS moi_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOI_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'moi_created_by')) AS moi_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOI_FORMAT'), JSONExtractString(if(op = 'd', before_data, after_data), 'moi_format')) AS moi_format,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_FORMAT_ERROR'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOI_FORMAT_ERROR'), JSONExtractString(if(op = 'd', before_data, after_data), 'moi_format_error')) AS moi_format_error,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOI_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'moi_modified_by')) AS moi_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MOI_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'MOI_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'moi_name')) AS moi_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_mode_of_identity'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
