-- source: CRM.tq_crm.tqc_qrtz_triggers  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name') AS trigger_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group') AS trigger_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_name') AS job_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_group') AS job_group,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description') AS description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'next_fire_time') AS next_fire_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'prev_fire_time') AS prev_fire_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority')  AS priority,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_state') AS trigger_state,
  JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_type') AS trigger_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'start_time') AS start_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'end_time')  AS end_time,
  JSONExtractString(if(op = 'd', before_data, after_data), 'calendar_name') AS calendar_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'misfire_instr') AS misfire_instr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_data') AS job_data,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_qrtz_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
