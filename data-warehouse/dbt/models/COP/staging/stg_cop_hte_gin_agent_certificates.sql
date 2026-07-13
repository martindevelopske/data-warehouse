-- source: COP.tq_crm.hte_gin_agent_certificates  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_AGNT_AGENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_AGNT_AGENT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_agnt_agent_code')) AS agc_agnt_agent_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_brn_code')) AS agc_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CERT_FROM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_CERT_FROM'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_cert_from')) AS agc_cert_from,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CERT_TO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_CERT_TO'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_cert_to')) AS agc_cert_to,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_code')) AS agc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_CPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_cpa_code')) AS agc_cpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_CT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_ct_code')) AS agc_ct_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_LAST_PRINTED_CERT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_LAST_PRINTED_CERT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_last_printed_cert')) AS agc_last_printed_cert,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_SOURCE_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_SOURCE_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_source_agn_code')) AS agc_source_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGC_BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agc_brn_sht_desc')) AS agc_brn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CER_LOT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGC_CER_LOT_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'agc_cer_lot_id')) AS agc_cer_lot_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CURRENT_STOCK'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGC_CURRENT_STOCK'), JSONExtractString(if(op = 'd', before_data, after_data), 'agc_current_stock')) AS agc_current_stock,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_gin_agent_certificates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
