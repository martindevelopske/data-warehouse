-- source: COP.tq_crm.tqc_maker_checker_configs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MKC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MKC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_code')) AS mkc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MKC_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MKC_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sprc_code')) AS mkc_sprc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MKC_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MKC_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sprca_code')) AS mkc_sprca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MKC_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MKC_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sprsa_code')) AS mkc_sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MKC_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'MKC_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'mkc_status')) AS mkc_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MKC_APPLICABLE_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'MKC_APPLICABLE_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'mkc_applicable_area')) AS mkc_applicable_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MKC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MKC_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mkc_sys_code')) AS mkc_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_maker_checker_configs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
