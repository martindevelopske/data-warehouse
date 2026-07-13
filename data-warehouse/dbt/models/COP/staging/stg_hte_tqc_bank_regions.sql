-- source: COP.tq_crm.hte_tqc_bank_regions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKR_AGN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_agn_code')) AS bnkr_agn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_code')) AS bnkr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKR_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_org_code')) AS bnkr_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKR_REG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkr_reg_code')) AS bnkr_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKR_WEF'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_wef')) AS bnkr_wef,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKR_WET'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_wet')) AS bnkr_wet,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_name')) AS bnkr_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKR_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkr_sht_desc')) AS bnkr_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_bank_regions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
