-- source: COP.tq_crm.portal_emails  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_id')) AS mail_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_OBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_OBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_object')) AS mail_object,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_sent')) AS mail_sent,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SKIPPED'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SKIPPED'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_skipped')) AS mail_skipped,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_TOUCHED'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_TOUCHED'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_touched')) AS mail_touched,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_TOUCHED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_TOUCHED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_touched_at')) AS mail_touched_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_CREATED_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_created_at')) AS mail_created_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SENT_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SENT_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_sent_at')) AS mail_sent_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_source')) AS mail_source,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_STATUS_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_STATUS_RESPONSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_status_response')) AS mail_status_response,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SERVED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SERVED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_served_by')) AS mail_served_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_TOUCH_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MAIL_TOUCH_ATTEMPTS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mail_touch_attempts')) AS mail_touch_attempts,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_LOCKED_FOR_PROCESSING'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_LOCKED_FOR_PROCESSING'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_locked_for_processing')) AS mail_locked_for_processing,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_TBS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_TBS_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_tbs_date')) AS mail_tbs_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SOURCE_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SOURCE_SYSTEM'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_source_system')) AS mail_source_system,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'portal_emails'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
