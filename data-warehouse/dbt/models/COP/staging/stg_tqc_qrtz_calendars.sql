-- source: COP.tq_crm.tqc_qrtz_calendars  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCHED_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name')) AS sched_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALENDAR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALENDAR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'calendar_name')) AS calendar_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CALENDAR'), JSONExtractString(if(op = 'd', before_data, after_data), 'CALENDAR'), JSONExtractString(if(op = 'd', before_data, after_data), 'calendar')) AS calendar,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_qrtz_calendars'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
