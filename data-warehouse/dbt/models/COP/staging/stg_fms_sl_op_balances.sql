-- source: COP.tq_crm.fms_sl_op_balances  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SOB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_code')) AS sob_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_SLA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SOB_SLA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_sla_code')) AS sob_sla_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_YEAR'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOB_YEAR'), JSONExtractString(if(op = 'd', before_data, after_data), 'sob_year')) AS sob_year,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_PERIOD'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOB_PERIOD'), JSONExtractString(if(op = 'd', before_data, after_data), 'sob_period')) AS sob_period,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_OP_BAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SOB_OP_BAL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_op_bal')) AS sob_op_bal,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_AS_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOB_AS_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'sob_as_at')) AS sob_as_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SOB_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sob_org_code')) AS sob_org_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SOB_SYS_MANUAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'SOB_SYS_MANUAL'), JSONExtractString(if(op = 'd', before_data, after_data), 'sob_sys_manual')) AS sob_sys_manual,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'fms_sl_op_balances'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
