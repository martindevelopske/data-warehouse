-- source: COP.tq_crm.tqc_camp_targets  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmt_code')) AS cmt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMT_ACC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmt_acc_code')) AS cmt_acc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmt_date')) AS cmt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMT_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CMT_CMP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmt_cmp_code')) AS cmt_cmp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CMT_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CMT_ACC_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cmt_acc_type')) AS cmt_acc_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_camp_targets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
