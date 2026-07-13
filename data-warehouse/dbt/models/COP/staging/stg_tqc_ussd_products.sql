-- source: COP.tq_crm.tqc_ussd_products  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USDP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USDP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdp_code')) AS usdp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USDP_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USDP_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdp_prod_code')) AS usdp_prod_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USDP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USDP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usdp_sys_code')) AS usdp_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_ussd_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
