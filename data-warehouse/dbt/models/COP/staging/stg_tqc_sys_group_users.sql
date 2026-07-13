-- source: COP.tq_crm.tqc_sys_group_users  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'GSUSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GSUSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsusr_code')) AS gsusr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GSUSR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GSUSR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsusr_sys_code')) AS gsusr_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GSUSR_GRP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GSUSR_GRP_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsusr_grp_usr_code')) AS gsusr_grp_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GSUSR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GSUSR_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gsusr_usr_code')) AS gsusr_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_group_users'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
