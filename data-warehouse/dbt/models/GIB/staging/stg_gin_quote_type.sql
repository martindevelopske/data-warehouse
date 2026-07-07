-- source: GIB.tq_gis.gin_quote_type  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qut_code')  AS qut_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qut_type') AS qut_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qut_type_desc') AS qut_type_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quote_type'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
