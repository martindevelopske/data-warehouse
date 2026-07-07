-- source: CRM.tq_crm.hte_gin_completion_remarks  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crm_code')  AS crm_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'crm_organization_code') AS crm_organization_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crm_applicable_area') AS crm_applicable_area,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crm_remark') AS crm_remark,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crm_remark_type') AS crm_remark_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'crm_title') AS crm_title,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_gin_completion_remarks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
