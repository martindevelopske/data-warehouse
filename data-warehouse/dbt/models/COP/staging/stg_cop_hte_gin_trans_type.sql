-- source: COP.tq_crm.hte_gin_trans_type  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRANS_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRANS_CATEGORY'), JSONExtractString(if(op = 'd', before_data, after_data), 'trans_category')) AS trans_category,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRANS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRANS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'trans_code')) AS trans_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRANS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRANS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'trans_desc')) AS trans_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRANS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRANS_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'trans_type')) AS trans_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_gin_trans_type'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
