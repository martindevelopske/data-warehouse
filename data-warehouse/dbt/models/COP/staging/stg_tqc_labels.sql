-- source: COP.tq_crm.tqc_labels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LABEL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LABEL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'label_code')) AS label_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LABEL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LABEL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'label_name')) AS label_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LABEL_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LABEL_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'label_value')) AS label_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LABEL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'LABEL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'label_status')) AS label_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LABEL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'LABEL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'label_desc')) AS label_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_labels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
