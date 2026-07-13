-- source: COP.tq_crm.tqc_acc_no  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TAC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TAC_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tac_no')) AS tac_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TAC_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TAC_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tac_twn_code')) AS tac_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TAC_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TAC_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tac_acc_type')) AS tac_acc_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_acc_no'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
