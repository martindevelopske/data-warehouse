-- source: COP.tq_crm.lms_ord_ri_rcpt_instl  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORRI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORRI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_code')) AS orri_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORRI_OPRI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORRI_OPRI_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_opri_code')) AS orri_opri_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORRI_PRTS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORRI_PRTS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_prts_code')) AS orri_prts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORRI_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ORRI_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'orri_amount')) AS orri_amount,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ORRI_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ORRI_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'orri_date')) AS orri_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'lms_ord_ri_rcpt_instl'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
