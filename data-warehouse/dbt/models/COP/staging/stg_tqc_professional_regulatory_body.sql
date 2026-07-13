-- source: COP.tq_crm.tqc_professional_regulatory_body  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRB_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'prb_code')) AS prb_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRB_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'prb_name')) AS prb_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRB_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'PRB_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'prb_description')) AS prb_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_professional_regulatory_body'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
