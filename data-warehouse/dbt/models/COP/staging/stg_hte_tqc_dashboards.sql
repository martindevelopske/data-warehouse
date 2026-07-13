-- source: COP.tq_crm.hte_tqc_dashboards  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DASHBOARD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DASHBOARD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dashboard_code')) AS dashboard_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DASHBOARD_CREATED_BY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DASHBOARD_CREATED_BY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dashboard_created_by')) AS dashboard_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DASHBOARD_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DASHBOARD_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'dashboard_created_date')) AS dashboard_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DASHBOARD_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DASHBOARD_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dashboard_org_code')) AS dashboard_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DASHBOARD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'DASHBOARD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'dashboard_name')) AS dashboard_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_dashboards'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
