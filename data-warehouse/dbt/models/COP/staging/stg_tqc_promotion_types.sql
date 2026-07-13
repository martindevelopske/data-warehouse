-- source: COP.tq_crm.tqc_promotion_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PROM_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prom_code')) AS prom_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROM_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROM_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'prom_type')) AS prom_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROM_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'prom_desc')) AS prom_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROM_PREFIX'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PROM_PREFIX'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prom_prefix')) AS prom_prefix,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROM_PROMOTE'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROM_PROMOTE'), JSONExtractString(if(op = 'd', before_data, after_data), 'prom_promote')) AS prom_promote,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_promotion_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
