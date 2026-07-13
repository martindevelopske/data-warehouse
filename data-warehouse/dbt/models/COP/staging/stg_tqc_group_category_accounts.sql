-- source: COP.tq_crm.tqc_group_category_accounts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'GTACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GTACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtacc_code')) AS gtacc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GTACC_GRPT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GTACC_GRPT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtacc_grpt_usr_code')) AS gtacc_grpt_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GTACC_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GTACC_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gtacc_acc_code')) AS gtacc_acc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_group_category_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
