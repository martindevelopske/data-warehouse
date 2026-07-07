-- source: GIB.tq_gis.gin_telematics_not_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tnt_code')  AS tnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tnt_notification_id') AS tnt_notification_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_notification_type') AS tnt_notification_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_date_created') AS tnt_date_created,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tnt_policy_id') AS tnt_policy_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_regist_url') AS tnt_regist_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_regist_policy_no') AS tnt_regist_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_email_body') AS tnt_email_body,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_email_subject') AS tnt_email_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_formatted_notif') AS tnt_formatted_notif,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_retrieval_date') AS tnt_retrieval_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_sent_status') AS tnt_sent_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_sent_date') AS tnt_sent_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tnt_not_type') AS tnt_not_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tnt_pol_code') AS tnt_pol_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_telematics_not_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
