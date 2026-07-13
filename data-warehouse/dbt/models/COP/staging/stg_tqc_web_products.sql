-- source: COP.tq_crm.tqc_web_products  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_code')) AS twp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_TWPC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWP_TWPC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_twpc_code')) AS twp_twpc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWP_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_prod_code')) AS twp_prod_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_PROD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWP_PROD_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'twp_prod_desc')) AS twp_prod_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_BIND_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWP_BIND_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_bind_code')) AS twp_bind_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_BINDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWP_BINDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'twp_binder')) AS twp_binder,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWP_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_agn_code')) AS twp_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_AGA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWP_AGA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twp_aga_code')) AS twp_aga_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWP_APPLICATION_FORM'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWP_APPLICATION_FORM'), JSONExtractString(if(op = 'd', before_data, after_data), 'twp_application_form')) AS twp_application_form,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
