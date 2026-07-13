-- source: COP.tq_crm.tqc_system_auth_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_code')) AS sar_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sar_name')) AS sar_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAR_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_sys_code')) AS sar_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_DEBIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAR_DEBIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_debit_limit')) AS sar_debit_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAR_CREDIT_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_credit_limit')) AS sar_credit_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_SAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAR_SAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_saa_code')) AS sar_saa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SAR_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sar_pro_code')) AS sar_pro_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SAR_PRO_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SAR_PRO_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sar_pro_sht_desc')) AS sar_pro_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_auth_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
