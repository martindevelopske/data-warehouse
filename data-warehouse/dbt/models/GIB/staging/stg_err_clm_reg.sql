-- source: GIB.tq_gis.err_clm_reg  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'claim_no') AS claim_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'yr')        AS yr,
  JSONExtractString(if(op = 'd', before_data, after_data), 'source')   AS source,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errm')     AS errm,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'err_clm_reg'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
