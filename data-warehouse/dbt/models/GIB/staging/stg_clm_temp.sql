-- source: GIB.tq_gis.clm_temp  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'year')     AS year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'scl')       AS scl,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pdt')       AS pdt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'claimno')  AS claimno,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'grsmove')   AS grsmove,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'clm_temp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
