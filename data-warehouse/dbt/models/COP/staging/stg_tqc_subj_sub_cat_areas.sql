-- source: COP.tq_crm.tqc_subj_sub_cat_areas  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_AREA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SSCA_AREA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_area_code')) AS ssca_area_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_AREA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SSCA_AREA_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_area_name')) AS ssca_area_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_AREA_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SSCA_AREA_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ssca_area_value')) AS ssca_area_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SSCA_AREA_SSCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SSCA_AREA_SSCA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ssca_area_ssca_code')) AS ssca_area_ssca_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_subj_sub_cat_areas'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
