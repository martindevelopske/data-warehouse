-- source: COP.tq_crm.jbpm4_sys_deployments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'JSD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'JSD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'jsd_sys_code')) AS jsd_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JSD_JPDL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'JSD_JPDL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'jsd_jpdl_name')) AS jsd_jpdl_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JSD_JPDL_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'JSD_JPDL_FILE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'jsd_jpdl_file_name')) AS jsd_jpdl_file_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_sys_deployments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
