-- source: GIB.tq_gis.gin_quotation_sources  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qsc_code')  AS qsc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_desc') AS qsc_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qsc_appl') AS qsc_appl,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_sources'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
