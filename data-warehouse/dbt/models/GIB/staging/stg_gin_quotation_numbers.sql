-- source: GIB.tq_gis.gin_quotation_numbers  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'qno_code')  AS qno_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qno_desc') AS qno_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'qno_number') AS qno_number,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_quotation_numbers'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
