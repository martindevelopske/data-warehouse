-- source: GIB.tq_gis.gin_security_doc_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdt_code')  AS sdt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_sht_desc') AS sdt_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sdt_desc') AS sdt_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_security_doc_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
