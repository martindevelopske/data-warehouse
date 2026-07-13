-- source: COP.tq_crm.product_information  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRODUCT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRODUCT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'product_id')) AS product_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRODUCT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRODUCT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'product_name')) AS product_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRODUCT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRODUCT_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'product_description')) AS product_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'product_information'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
