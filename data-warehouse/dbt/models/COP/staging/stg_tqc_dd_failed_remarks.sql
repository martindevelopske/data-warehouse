-- source: COP.tq_crm.tqc_dd_failed_remarks  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DFR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DFR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dfr_code')) AS dfr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DFR_FAILED_REMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'DFR_FAILED_REMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'dfr_failed_remark')) AS dfr_failed_remark,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DFR_APPL_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DFR_APPL_LEVEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'dfr_appl_level')) AS dfr_appl_level,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_dd_failed_remarks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
