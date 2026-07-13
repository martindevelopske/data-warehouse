-- source: COP.tq_crm.hte_tqc_subj_categories  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sca_code')) AS sca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCA_SUBJ_AREA'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SCA_SUBJ_AREA'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sca_subj_area')) AS sca_subj_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sca_desc')) AS sca_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SCA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SCA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sca_name')) AS sca_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_subj_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
