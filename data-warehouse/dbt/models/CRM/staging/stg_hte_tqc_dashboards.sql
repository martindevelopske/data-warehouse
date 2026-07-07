-- source: CRM.tq_crm.hte_tqc_dashboards  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')       AS rn_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dashboard_code') AS dashboard_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dashboard_created_by') AS dashboard_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dashboard_created_date') AS dashboard_created_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dashboard_org_code') AS dashboard_org_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dashboard_name') AS dashboard_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'hte_tqc_dashboards'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
