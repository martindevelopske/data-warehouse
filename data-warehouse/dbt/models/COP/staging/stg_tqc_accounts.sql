-- source: COP.tq_crm.tqc_accounts  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'acc_code')) AS acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'acc_type')) AS acc_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACC_TYPE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACC_TYPE_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'acc_type_code')) AS acc_type_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'tqc_accounts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
