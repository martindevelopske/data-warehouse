-- source: COP.tq_crm.portal_sms  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_id')) AS sms_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_OBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_OBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_object')) AS sms_object,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sent')) AS sms_sent,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SKIPPED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SKIPPED'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_skipped')) AS sms_skipped,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_TOUCHED'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_TOUCHED'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_touched')) AS sms_touched,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_TOUCHED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_TOUCHED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_touched_at')) AS sms_touched_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_created_at')) AS sms_created_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SENT_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SENT_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_sent_at')) AS sms_sent_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_source')) AS sms_source,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_STATUS_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_STATUS_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_status_response')) AS sms_status_response,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SERVED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SERVED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_served_by')) AS sms_served_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_TOUCH_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMS_TOUCH_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sms_touch_attempts')) AS sms_touch_attempts,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_LOCKED_FOR_PROCESSING'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_LOCKED_FOR_PROCESSING'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_locked_for_processing')) AS sms_locked_for_processing,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_TBS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_TBS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_tbs_date')) AS sms_tbs_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMS_SOURCE_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMS_SOURCE_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'sms_source_system')) AS sms_source_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'portal_sms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
