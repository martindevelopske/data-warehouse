-- source: COP.tq_crm.tqc_banks_logs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkl_code')) AS bnkl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_BANK_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKL_BANK_OLD'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_bank_old')) AS bnkl_bank_old,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_BANK_CURR'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKL_BANK_CURR'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_bank_curr')) AS bnkl_bank_curr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_BANK_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKL_BANK_NEW'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_bank_new')) AS bnkl_bank_new,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKL_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_user')) AS bnkl_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKL_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_action')) AS bnkl_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BNKL_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'bnkl_date')) AS bnkl_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BNKL_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'BNKL_BNK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'bnkl_bnk_code')) AS bnkl_bnk_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_banks_logs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
