-- source: GIB.tq_gis.gin_cert_categories  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctc_code')  AS ctc_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctc_sht_desc') AS ctc_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ctc_desc') AS ctc_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_cert_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
