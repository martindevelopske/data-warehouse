-- source: GIB.tq_gis.gin_notification_recipients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'not_rec_code') AS not_rec_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'not_rec_not_code') AS not_rec_not_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_rec_email_sms') AS not_rec_email_sms,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_rec_recipient') AS not_rec_recipient,
  JSONExtractString(if(op = 'd', before_data, after_data), 'not_rec_sht_desc') AS not_rec_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_notification_recipients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
