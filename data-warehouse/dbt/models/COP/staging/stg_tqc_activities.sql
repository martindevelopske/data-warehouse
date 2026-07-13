-- source: COP.tq_crm.tqc_activities  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_code')) AS act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_ACTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_ACTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_acty_code')) AS act_acty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_wef')) AS act_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_wet')) AS act_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_DURATION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_duration')) AS act_duration,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_subject')) AS act_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_location')) AS act_location,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_ASSIGNED_TO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_ASSIGNED_TO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_assigned_to')) AS act_assigned_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_RELATED_TO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_RELATED_TO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_related_to')) AS act_related_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_STATUS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_STATUS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_status_id')) AS act_status_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_description')) AS act_description,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_REMINDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_REMINDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_reminder')) AS act_reminder,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_TEAM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_TEAM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_team')) AS act_team,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_REMINDER_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACT_REMINDER_TIME'), JSONExtractString(if(op = 'd', before_data, after_data), 'act_reminder_time')) AS act_reminder_time,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACT_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACT_MSGT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_msgt_code')) AS act_msgt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
