-- source: CRM.tq_crm.tqc_task_escalations  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tte_task_id') AS tte_task_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tte_jpdl_name') AS tte_jpdl_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tte_activity_name') AS tte_activity_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tte_level') AS tte_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tte_assignee') AS tte_assignee,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_task_escalations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
