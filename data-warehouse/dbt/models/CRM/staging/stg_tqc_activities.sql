-- source: CRM.tq_crm.tqc_activities  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_code')  AS act_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_acty_code') AS act_acty_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_wef')  AS act_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_wet')  AS act_wet,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_duration') AS act_duration,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_subject') AS act_subject,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_location') AS act_location,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_assigned_to') AS act_assigned_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_related_to') AS act_related_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_status_id') AS act_status_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_description') AS act_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_reminder') AS act_reminder,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_team')  AS act_team,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_reminder_time') AS act_reminder_time,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'act_msgt_code') AS act_msgt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_activities'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
