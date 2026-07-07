-- source: CRM.tq_crm.temp_bpm_screens  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrn_code') AS scrn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scrn_task_desc') AS scrn_task_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'scrn_name') AS scrn_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scrn_sys_code') AS scrn_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'temp_bpm_screens'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
