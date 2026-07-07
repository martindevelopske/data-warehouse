-- source: GIB.tq_gis.gin_cleaned_dbn  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mtran_no')  AS mtran_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cleaned')  AS cleaned,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errors')   AS errors,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cleaned_dbn'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
