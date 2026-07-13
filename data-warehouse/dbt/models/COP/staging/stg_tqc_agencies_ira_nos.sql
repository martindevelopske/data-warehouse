-- source: COP.tq_crm.tqc_agencies_ira_nos  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AIN_BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AIN_BRN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ain_brn_name')) AS ain_brn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AIN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AIN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ain_sht_desc')) AS ain_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AIN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'AIN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ain_name')) AS ain_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AIN_CURRENT_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AIN_CURRENT_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ain_current_reg_code')) AS ain_current_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AIN_ACCOUNT_MNGR'), JSONExtractString(if(op = 'd', before_data, after_data), 'AIN_ACCOUNT_MNGR'), JSONExtractString(if(op = 'd', before_data, after_data), 'ain_account_mngr')) AS ain_account_mngr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AIN_NEW_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AIN_NEW_REG_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ain_new_reg_code')) AS ain_new_reg_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AIN_ACC_MNGR_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'AIN_ACC_MNGR_AGN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ain_acc_mngr_agn_code')) AS ain_acc_mngr_agn_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agencies_ira_nos'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
