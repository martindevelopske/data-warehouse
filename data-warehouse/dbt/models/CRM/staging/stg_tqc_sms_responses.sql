-- source: CRM.tq_crm.tqc_sms_responses  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'smsr_code') AS smsr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'smsr_sms_sent_response') AS smsr_sms_sent_response,
  JSONExtractString(if(op = 'd', before_data, after_data), 'smsr_response_meaning') AS smsr_response_meaning,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_sms_responses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
