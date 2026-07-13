-- source: COP.tq_crm.tqc_agent_chkoff_rates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'acr_code')) AS acr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'acr_agn_code')) AS acr_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACR_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACR_RATE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'acr_rate')) AS acr_rate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACR_DATE_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACR_DATE_FROM'), JSONExtractString(if(op = 'd', before_data, after_data), 'acr_date_from')) AS acr_date_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACR_DATE_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACR_DATE_TO'), JSONExtractString(if(op = 'd', before_data, after_data), 'acr_date_to')) AS acr_date_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACR_RATE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACR_RATE_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'acr_rate_type')) AS acr_rate_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agent_chkoff_rates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
