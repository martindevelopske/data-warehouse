-- source: CRM.tq_crm.tqc_faqs_responses  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'faq_response_code') AS faq_response_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'response_faq_code') AS response_faq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'faq_response') AS faq_response,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_faqs_responses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
