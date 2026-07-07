-- source: GIB.tq_gis.gin_xol_treaty_summary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrtsum_xol_code') AS xtrtsum_xol_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrtsum_fiscal_year') AS xtrtsum_fiscal_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrtsum_gross_paid') AS xtrtsum_gross_paid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrtsum_gross_resv') AS xtrtsum_gross_resv,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrtsum_paid_trt_share') AS xtrtsum_paid_trt_share,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrtsum_resv_trt_share') AS xtrtsum_resv_trt_share,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'xtrtsum_xols_code') AS xtrtsum_xols_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_xol_treaty_summary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
