-- source: GIB.tq_gis.gin_policy_cancel_notification  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_can_notif_code') AS pol_can_notif_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_can_notif_user') AS pol_can_notif_user,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pol_canc_notif_batch_no') AS pol_canc_notif_batch_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_canc_notif_sent') AS pol_canc_notif_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_canc_notif_sent_date') AS pol_canc_notif_sent_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pol_can_notif_date') AS pol_can_notif_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_policy_cancel_notification'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
