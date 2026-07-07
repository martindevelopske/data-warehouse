-- source: CRM.tq_crm.tqc_backup_systems  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bksys_sys_code') AS bksys_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'bksys_timestamp') AS bksys_timestamp,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bksys_completed') AS bksys_completed,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bksys_username') AS bksys_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bksys_logfile') AS bksys_logfile,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_backup_systems'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
