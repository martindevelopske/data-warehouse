-- source: GIB.tq_gis.gin_pending_reasons_types  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rst_code')  AS rst_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rst_sht_desc') AS rst_sht_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rst_desc') AS rst_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_pending_reasons_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
