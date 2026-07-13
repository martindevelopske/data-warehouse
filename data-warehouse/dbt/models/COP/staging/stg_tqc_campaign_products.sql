-- source: COP.tq_crm.tqc_campaign_products  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpro_code')) AS cpro_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPRO_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPRO_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpro_pro_code')) AS cpro_pro_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPRO_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CPRO_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'cpro_sht_desc')) AS cpro_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CPRO_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CPRO_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cpro_cmp_code')) AS cpro_cmp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_campaign_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
