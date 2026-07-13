-- source: COP.tq_crm.tqc_agency_products  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnp_code')) AS agnp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNP_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNP_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnp_agn_code')) AS agnp_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGNP_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGNP_PROD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agnp_prod_code')) AS agnp_prod_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_products'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
