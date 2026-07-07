-- source: GIB.tq_gis.gin_web_pol_und_notifications  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_notification_code') AS pol_notification_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_notification_batch_number') AS pol_notification_batch_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_notification_policy_number') AS pol_notification_policy_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_notification_sent') AS pol_notification_sent,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_pol_und_notifications'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
