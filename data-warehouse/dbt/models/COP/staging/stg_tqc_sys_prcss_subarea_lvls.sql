-- source: COP.tq_crm.tqc_sys_prcss_subarea_lvls  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_code')) AS spsal_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAL_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAL_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_sprsa_code')) AS spsal_sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAL_SPSAT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAL_SPSAT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_spsat_code')) AS spsal_spsat_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAL_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAL_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_level')) AS spsal_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAL_APPROVER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPSAL_APPROVER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'spsal_approver_type')) AS spsal_approver_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAL_APPROVER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAL_APPROVER_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsal_approver_id')) AS spsal_approver_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_prcss_subarea_lvls'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
