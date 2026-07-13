-- source: COP.tq_crm.tqc_sys_roles_prcs_area  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_code')) AS srpra_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_SRPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPRA_SRPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_srprc_code')) AS srpra_srprc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPRA_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_sprca_code')) AS srpra_sprca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPRA_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpra_grant_date')) AS srpra_grant_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'tqc_sys_roles_prcs_area'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
