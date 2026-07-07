-- source: GIB.tq_gis.claims_reg_diff  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'clm_no')   AS clm_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'yr_miss')   AS yr_miss,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uw_yr')     AS uw_yr,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'claims_reg_diff'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
