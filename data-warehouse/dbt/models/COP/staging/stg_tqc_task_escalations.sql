-- source: COP.tq_crm.tqc_task_escalations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTE_TASK_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TTE_TASK_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tte_task_id')) AS tte_task_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTE_JPDL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTE_JPDL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tte_jpdl_name')) AS tte_jpdl_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTE_ACTIVITY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTE_ACTIVITY_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tte_activity_name')) AS tte_activity_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTE_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TTE_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tte_level')) AS tte_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TTE_ASSIGNEE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TTE_ASSIGNEE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tte_assignee')) AS tte_assignee,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_task_escalations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
