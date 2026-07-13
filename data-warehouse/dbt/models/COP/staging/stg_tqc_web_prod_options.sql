-- source: COP.tq_crm.tqc_web_prod_options  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_code')) AS twpo_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPO_POP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPO_POP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_pop_code')) AS twpo_pop_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPO_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TWPO_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'twpo_desc')) AS twpo_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPO_BIND_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPO_BIND_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_bind_code')) AS twpo_bind_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TWPO_TWP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TWPO_TWP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'twpo_twp_code')) AS twpo_twp_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_prod_options'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
