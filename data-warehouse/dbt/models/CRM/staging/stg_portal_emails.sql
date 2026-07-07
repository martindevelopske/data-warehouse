-- source: CRM.tq_crm.portal_emails  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_id')  AS mail_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_object') AS mail_object,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_sent') AS mail_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_skipped') AS mail_skipped,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_touched') AS mail_touched,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_touched_at') AS mail_touched_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_created_at') AS mail_created_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_sent_at') AS mail_sent_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_source') AS mail_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_status_response') AS mail_status_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_served_by') AS mail_served_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mail_touch_attempts') AS mail_touch_attempts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_locked_for_processing') AS mail_locked_for_processing,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_tbs_date') AS mail_tbs_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_source_system') AS mail_source_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'portal_emails'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
