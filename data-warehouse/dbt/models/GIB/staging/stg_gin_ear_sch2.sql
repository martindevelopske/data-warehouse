-- source: GIB.tq_gis.gin_ear_sch2  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ges_code')  AS ges_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ges_ipu_code') AS ges_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ges_insured_items') AS ges_insured_items,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ges_indemnity_limit') AS ges_indemnity_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ges_deductibles') AS ges_deductibles,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ges_item_no') AS ges_item_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ges_deductibles_yn') AS ges_deductibles_yn,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ges_qr_code') AS ges_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ges_qsr_code') AS ges_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ear_sch2'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
