-- source: COP.tq_crm.hte_tqc_sys_process_sub_areas  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_code')) AS sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRSA_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_sprc_code')) AS sprsa_sprc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRSA_SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprsa_sprca_code')) AS sprsa_sprca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_DEFAULT_USR_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRSA_DEFAULT_USR_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_default_usr_code')) AS sprsa_default_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRSA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_sht_desc')) AS sprsa_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_SUB_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRSA_SUB_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_sub_area')) AS sprsa_sub_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRSA_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_type')) AS sprsa_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRSA_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRSA_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprsa_visible')) AS sprsa_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_sys_process_sub_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
