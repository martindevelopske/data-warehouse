-- source: COP.tq_crm.tqc_activity_tasks  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_code')) AS at_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AT_ACT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_act_code')) AS at_act_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_DATE_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'AT_DATE_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'at_date_from')) AS at_date_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_DATE_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'AT_DATE_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'at_date_to')) AS at_date_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'AT_SUBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'at_subject')) AS at_subject,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_STATUS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AT_STATUS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_status_id')) AS at_status_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_PRIORITY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AT_PRIORITY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_priority_code')) AS at_priority_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_acc_code')) AS at_acc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_activity_tasks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
