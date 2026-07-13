-- source: COP.tq_crm.hte_gin_clause  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cls_code')) AS cls_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLS_EDITABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLS_EDITABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cls_editable')) AS cls_editable,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLS_HEADING'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLS_HEADING'), JSONExtractString(if(op = 'd', before_data, after_data), 'cls_heading')) AS cls_heading,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'cls_sht_desc')) AS cls_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cls_type')) AS cls_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLS_WORDING'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLS_WORDING'), JSONExtractString(if(op = 'd', before_data, after_data), 'cls_wording')) AS cls_wording,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_gin_clause'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
