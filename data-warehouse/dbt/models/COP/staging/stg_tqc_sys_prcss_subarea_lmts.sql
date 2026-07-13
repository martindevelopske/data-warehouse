-- source: COP.tq_crm.tqc_sys_prcss_subarea_lmts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_code')) AS spsat_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAT_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAT_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_sprsa_code')) AS spsat_sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAT_NO_OF_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAT_NO_OF_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_no_of_level')) AS spsat_no_of_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAT_MIN_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAT_MIN_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_min_limit')) AS spsat_min_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAT_MAX_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAT_MAX_LIMIT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_max_limit')) AS spsat_max_limit,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAT_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPSAT_PRO_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spsat_pro_code')) AS spsat_pro_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPSAT_PRO_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPSAT_PRO_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spsat_pro_sht_desc')) AS spsat_pro_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_prcss_subarea_lmts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
