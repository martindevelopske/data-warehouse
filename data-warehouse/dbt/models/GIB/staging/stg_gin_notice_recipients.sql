-- source: GIB.tq_gis.gin_notice_recipients  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gnr_code')  AS gnr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gnr_grnd_code') AS gnr_grnd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_recipient_type') AS gnr_recipient_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_recipient_code') AS gnr_recipient_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_recipient_name') AS gnr_recipient_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_channel_type') AS gnr_channel_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_recipient_address') AS gnr_recipient_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_status') AS gnr_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_sent_date') AS gnr_sent_date,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'gnr_attempt_count') AS gnr_attempt_count,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_last_attempt_date') AS gnr_last_attempt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_created_date') AS gnr_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_modified_date') AS gnr_modified_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_sent_by') AS gnr_sent_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_subject') AS gnr_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_body') AS gnr_body,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_body_plain') AS gnr_body_plain,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_cc_addresses') AS gnr_cc_addresses,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_bcc_addresses') AS gnr_bcc_addresses,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_additional_parties') AS gnr_additional_parties,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_comments') AS gnr_comments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_error_message') AS gnr_error_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'gnr_scheduled_date') AS gnr_scheduled_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_notice_recipients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
