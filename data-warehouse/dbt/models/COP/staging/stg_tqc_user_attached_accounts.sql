-- source: COP.tq_crm.tqc_user_attached_accounts  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'UAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UAA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_code')) AS uaa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UAA_GRPT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UAA_GRPT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_grpt_usr_code')) AS uaa_grpt_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UAA_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UAA_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_acc_code')) AS uaa_acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'UAA_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'UAA_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'uaa_usr_code')) AS uaa_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'tqc_user_attached_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
