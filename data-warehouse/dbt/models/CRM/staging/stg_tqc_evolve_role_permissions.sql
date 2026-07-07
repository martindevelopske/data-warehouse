-- source: CRM.tq_crm.tqc_evolve_role_permissions  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'erp_id')    AS erp_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'erp_role_id') AS erp_role_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'erp_permission_id') AS erp_permission_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erp_expires_at') AS erp_expires_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erp_created_by') AS erp_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erp_created_at') AS erp_created_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erp_updated_by') AS erp_updated_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erp_updated_at') AS erp_updated_at,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_evolve_role_permissions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
