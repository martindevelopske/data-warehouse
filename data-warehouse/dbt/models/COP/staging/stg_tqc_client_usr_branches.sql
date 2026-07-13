-- source: COP.tq_crm.tqc_client_usr_branches  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCUB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCUB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcub_code')) AS tcub_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCUB_ACWA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCUB_ACWA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcub_acwa_code')) AS tcub_acwa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCUB_TCB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TCUB_TCB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tcub_tcb_code')) AS tcub_tcb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TCUB_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TCUB_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tcub_default')) AS tcub_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_usr_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
