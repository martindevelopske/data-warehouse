-- source: GIB.tq_gis.gin_scheme_3s  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch3_code') AS sch3_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sch3_journey_det') AS sch3_journey_det,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch3_git_code') AS sch3_git_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch3_ipp_code') AS sch3_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch3_ipu_code') AS sch3_ipu_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sch3_sum_insured') AS sch3_sum_insured,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_scheme_3s'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
