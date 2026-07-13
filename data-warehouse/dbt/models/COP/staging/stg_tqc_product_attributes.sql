-- source: COP.tq_crm.tqc_product_attributes  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_code')) AS tpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_SYSTEM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_SYSTEM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_system')) AS tpa_system,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TPA_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tpa_prod_code')) AS tpa_prod_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_PROD_SHTDESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_PROD_SHTDESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_prod_shtdesc')) AS tpa_prod_shtdesc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_PROD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_PROD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_prod_desc')) AS tpa_prod_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TPA_PROD_NARRATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'TPA_PROD_NARRATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'tpa_prod_narration')) AS tpa_prod_narration,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_product_attributes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
