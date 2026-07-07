-- source: GIB.tq_gis.gin_indar_deductable_a_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ded_code')  AS ded_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ded_ipu_code') AS ded_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ded_deductible') AS ded_deductible,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ded_other_deductibles') AS ded_other_deductibles,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ded_qr_code') AS ded_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ded_qsr_code') AS ded_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_indar_deductable_a_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
