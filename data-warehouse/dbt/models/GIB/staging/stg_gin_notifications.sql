-- source: GIB.tq_gis.gin_notifications  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'not_code')  AS not_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_name') AS not_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_description') AS not_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_module') AS not_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_process') AS not_process,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_email_status') AS not_email_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_sms_status') AS not_sms_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_duration') AS not_duration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_notifications'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
