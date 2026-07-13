-- source: COP.tq_crm.hte_tqc_subj_areas  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUBJ_AREA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SUBJ_AREA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'subj_area_code')) AS subj_area_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUBJ_AREA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SUBJ_AREA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'subj_area_name')) AS subj_area_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_subj_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
