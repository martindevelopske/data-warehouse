-- source: COP.tq_crm.tqc_faqs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FAQ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'faq_code')) AS faq_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAQ_QUESTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'FAQ_QUESTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'faq_question')) AS faq_question,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FAQ_TOPIC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'FAQ_TOPIC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'faq_topic_code')) AS faq_topic_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_faqs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
