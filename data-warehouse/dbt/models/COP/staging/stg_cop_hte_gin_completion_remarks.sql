-- source: COP.tq_crm.hte_gin_completion_remarks  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crm_code')) AS crm_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRM_ORGANIZATION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CRM_ORGANIZATION_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'crm_organization_code')) AS crm_organization_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRM_APPLICABLE_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRM_APPLICABLE_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'crm_applicable_area')) AS crm_applicable_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRM_REMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRM_REMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'crm_remark')) AS crm_remark,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRM_REMARK_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRM_REMARK_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'crm_remark_type')) AS crm_remark_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CRM_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CRM_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'crm_title')) AS crm_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_gin_completion_remarks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
