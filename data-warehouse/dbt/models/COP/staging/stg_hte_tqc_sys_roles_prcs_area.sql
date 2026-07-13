-- source: COP.tq_crm.hte_tqc_sys_roles_prcs_area  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPRA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_code')) AS srpra_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRPRA_GRANT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srpra_grant_date')) AS srpra_grant_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPRA_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_sprca_code')) AS srpra_sprca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRPRA_SRPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRPRA_SRPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srpra_srprc_code')) AS srpra_srprc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_sys_roles_prcs_area'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
