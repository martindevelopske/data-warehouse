-- source: COP.tq_crm.tqc_sms_responses  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMSR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'smsr_code')) AS smsr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMSR_SMS_SENT_RESPONSE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SMSR_SMS_SENT_RESPONSE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'smsr_sms_sent_response')) AS smsr_sms_sent_response,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SMSR_RESPONSE_MEANING'), JSONExtractString(if(op = 'd', before_data, after_data), 'SMSR_RESPONSE_MEANING'), JSONExtractString(if(op = 'd', before_data, after_data), 'smsr_response_meaning')) AS smsr_response_meaning,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sms_responses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
