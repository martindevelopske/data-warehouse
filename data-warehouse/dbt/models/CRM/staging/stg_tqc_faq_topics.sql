-- source: CRM.tq_crm.tqc_faq_topics  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'topic_code') AS topic_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'topic_title') AS topic_title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'topic_pro_code') AS topic_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_faq_topics'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
