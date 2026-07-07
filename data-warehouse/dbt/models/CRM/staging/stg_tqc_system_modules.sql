-- source: CRM.tq_crm.tqc_system_modules  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsm_code')  AS tsm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsm_sht_desc') AS tsm_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tsm_desc') AS tsm_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsm_sys_code') AS tsm_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_modules'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
