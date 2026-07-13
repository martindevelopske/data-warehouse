-- source: COP.tq_crm.tqc_qrtz_fired_triggers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ENTRY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'ENTRY_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'entry_id')) AS entry_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name')) AS trigger_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group')) AS trigger_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSTANCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'INSTANCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'instance_name')) AS instance_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FIRED_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FIRED_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'fired_time')) AS fired_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRIORITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRIORITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority')) AS priority,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'state')) AS state,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_name')) AS job_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'JOB_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'JOB_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'job_group')) AS job_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IS_NONCONCURRENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'IS_NONCONCURRENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'is_nonconcurrent')) AS is_nonconcurrent,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REQUESTS_RECOVERY'), JSONExtractString(if(op = 'd', before_data, after_data), 'REQUESTS_RECOVERY'), JSONExtractString(if(op = 'd', before_data, after_data), 'requests_recovery')) AS requests_recovery,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_fired_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
