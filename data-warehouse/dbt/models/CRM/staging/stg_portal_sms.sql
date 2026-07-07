-- source: CRM.tq_crm.portal_sms  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_id')   AS sms_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_object') AS sms_object,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sent') AS sms_sent,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_skipped') AS sms_skipped,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_touched') AS sms_touched,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_touched_at') AS sms_touched_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_created_at') AS sms_created_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sent_at') AS sms_sent_at,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_source') AS sms_source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_status_response') AS sms_status_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_served_by') AS sms_served_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_touch_attempts') AS sms_touch_attempts,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_locked_for_processing') AS sms_locked_for_processing,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_tbs_date') AS sms_tbs_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sms_source_system') AS sms_source_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'portal_sms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
