-- source: COP.tq_crm.tqc_qrtz_simple_triggers  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_name')) AS trigger_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRIGGER_GROUP'), JSONExtractString(if(op = 'd', before_data, after_data), 'trigger_group')) AS trigger_group,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REPEAT_COUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REPEAT_COUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeat_count')) AS repeat_count,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REPEAT_INTERVAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'REPEAT_INTERVAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeat_interval')) AS repeat_interval,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TIMES_TRIGGERED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TIMES_TRIGGERED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'times_triggered')) AS times_triggered,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_simple_triggers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
