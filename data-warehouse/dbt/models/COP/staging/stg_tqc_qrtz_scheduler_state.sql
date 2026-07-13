-- source: COP.tq_crm.tqc_qrtz_scheduler_state  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSTANCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'INSTANCE_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'instance_name')) AS instance_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LAST_CHECKIN_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LAST_CHECKIN_TIME'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'last_checkin_time')) AS last_checkin_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHECKIN_INTERVAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHECKIN_INTERVAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'checkin_interval')) AS checkin_interval,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_scheduler_state'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
