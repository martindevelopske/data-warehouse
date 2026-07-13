-- source: COP.tq_crm.hte_tqc_subj_sub_categories  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SSCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_code')) AS ssca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_SCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SSCA_SCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_sca_code')) AS ssca_sca_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SSCA_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_desc')) AS ssca_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SSCA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_name')) AS ssca_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SSCA_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_value')) AS ssca_value,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_subj_sub_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
