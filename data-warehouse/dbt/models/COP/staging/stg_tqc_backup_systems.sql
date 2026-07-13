-- source: COP.tq_crm.tqc_backup_systems  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BKSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BKSYS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bksys_sys_code')) AS bksys_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BKSYS_TIMESTAMP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BKSYS_TIMESTAMP'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bksys_timestamp')) AS bksys_timestamp,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BKSYS_COMPLETED'), JSONExtractString(if(op = 'd', before_data, after_data), 'BKSYS_COMPLETED'), JSONExtractString(if(op = 'd', before_data, after_data), 'bksys_completed')) AS bksys_completed,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BKSYS_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BKSYS_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bksys_username')) AS bksys_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BKSYS_LOGFILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BKSYS_LOGFILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bksys_logfile')) AS bksys_logfile,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_backup_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
