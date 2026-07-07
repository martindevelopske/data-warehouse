-- source: GIB.tq_gis.evt_notify_status  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'notify_id') AS notify_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sub_notify_id') AS sub_notify_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'admin_id')  AS admin_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'notify_method') AS notify_method,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'status')    AS status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'message')  AS message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'notify_time') AS notify_time,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'evt_notify_status'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
