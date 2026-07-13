-- source: COP.tq_crm.tqc_agencies_classes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNC_CLASS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNC_CLASS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnc_class_code')) AS agnc_class_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNC_CLASS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGNC_CLASS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agnc_class_desc')) AS agnc_class_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agencies_classes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
