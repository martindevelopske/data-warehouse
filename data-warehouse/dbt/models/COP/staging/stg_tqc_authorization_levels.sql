-- source: COP.tq_crm.tqc_authorization_levels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQAL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_code')) AS tqal_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQAL_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQAL_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_sprsa_code')) AS tqal_sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQAL_LEVEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQAL_LEVEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_level_id')) AS tqal_level_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQAL_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQAL_SRLS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqal_srls_code')) AS tqal_srls_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_authorization_levels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
