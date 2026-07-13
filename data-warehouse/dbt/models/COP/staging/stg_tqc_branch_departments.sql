-- source: COP.tq_crm.tqc_branch_departments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdep_code')) AS bdep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDEP_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDEP_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdep_brn_code')) AS bdep_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDEP_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BDEP_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bdep_dep_code')) AS bdep_dep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDEP_DEPT_HEAD'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDEP_DEPT_HEAD'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdep_dept_head')) AS bdep_dept_head,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDEP_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDEP_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdep_wef')) AS bdep_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BDEP_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'BDEP_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'bdep_wet')) AS bdep_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_branch_departments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
