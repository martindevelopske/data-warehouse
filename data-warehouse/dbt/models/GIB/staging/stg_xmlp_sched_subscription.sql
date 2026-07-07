-- source: GIB.tq_gis.xmlp_sched_subscription  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_updated') AS last_updated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created')  AS created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'notification_destination') AS notification_destination,
  JSONExtractString(if(op = 'd', before_data, after_data), 'notification_type') AS notification_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'subscriber') AS subscriber,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_id')    AS job_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'subscription_id') AS subscription_id,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'xmlp_sched_subscription'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
