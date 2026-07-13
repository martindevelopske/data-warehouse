-- source: COP.tq_crm.tqc_faq_topics  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOPIC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TOPIC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'topic_code')) AS topic_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOPIC_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOPIC_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'topic_title')) AS topic_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOPIC_PRO_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOPIC_PRO_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'topic_pro_code')) AS topic_pro_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_faq_topics'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
