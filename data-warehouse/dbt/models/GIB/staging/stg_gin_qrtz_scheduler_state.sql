-- source: GIB.tq_gis.gin_qrtz_scheduler_state  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sched_name') AS sched_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'instance_name') AS instance_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'last_checkin_time') AS last_checkin_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'checkin_interval') AS checkin_interval,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_qrtz_scheduler_state'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
