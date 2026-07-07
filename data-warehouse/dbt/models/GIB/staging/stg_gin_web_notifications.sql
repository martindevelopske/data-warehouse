-- source: GIB.tq_gis.gin_web_notifications  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'not_code')  AS not_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'not_clnt_code') AS not_clnt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_subject') AS not_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_mode') AS not_mode,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_message') AS not_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_ref_no') AS not_ref_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_delivered') AS not_delivered,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_read') AS not_read,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_date_created') AS not_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_date_sent') AS not_date_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_date_read') AS not_date_read,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_notifications'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
