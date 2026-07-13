-- source: COP.tq_crm.tqc_insurance_purpose  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INSP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'insp_code')) AS insp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INSP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'INSP_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'insp_name')) AS insp_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_insurance_purpose'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
