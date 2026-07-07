-- source: GIB.tq_gis.gin_notifications_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nl_code')   AS nl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nl_type')  AS nl_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nl_message') AS nl_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nl_recipient_address') AS nl_recipient_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nl_sender_address') AS nl_sender_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nl_subject') AS nl_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nl_response') AS nl_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nl_response_date') AS nl_response_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_notifications_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
