-- source: COP.tq_crm.tqc_qrtz_triggers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name')) AS trigger_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group')) AS trigger_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_name')) AS job_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_group')) AS job_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'description')) AS description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEXT_FIRE_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEXT_FIRE_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'next_fire_time')) AS next_fire_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PREV_FIRE_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PREV_FIRE_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prev_fire_time')) AS prev_fire_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRIORITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRIORITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority')) AS priority,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_state')) AS trigger_state,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_type')) AS trigger_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'START_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'START_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'start_time')) AS start_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'END_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'END_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_time')) AS end_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALENDAR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALENDAR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'calendar_name')) AS calendar_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MISFIRE_INSTR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MISFIRE_INSTR'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'misfire_instr')) AS misfire_instr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_DATA'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_data')) AS job_data,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
