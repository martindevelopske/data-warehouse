-- source: COP.tq_crm.tqc_evolve_role_permissions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERP_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'erp_id')) AS erp_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_ROLE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERP_ROLE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'erp_role_id')) AS erp_role_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_PERMISSION_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERP_PERMISSION_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'erp_permission_id')) AS erp_permission_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERP_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'erp_expires_at')) AS erp_expires_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERP_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'erp_created_by')) AS erp_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERP_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'erp_created_at')) AS erp_created_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERP_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'erp_updated_by')) AS erp_updated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERP_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERP_UPDATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'erp_updated_at')) AS erp_updated_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_evolve_role_permissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
