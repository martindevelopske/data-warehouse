-- source: COP.tq_crm.hte_tqc_sys_process_areas  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprca_code')) AS sprca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRCA_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPRCA_SPRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sprca_sprc_code')) AS sprca_sprc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRCA_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRCA_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_area')) AS sprca_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRCA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRCA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_sht_desc')) AS sprca_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPRCA_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPRCA_VISIBLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'sprca_visible')) AS sprca_visible,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_sys_process_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
