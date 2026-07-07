-- source: CRM.tq_crm.tqc_faqs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'faq_code')  AS faq_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'faq_question') AS faq_question,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'faq_topic_code') AS faq_topic_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_faqs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
